import datetime
import os
import serial
import sys
from time import sleep



port = "/dev/ttyUSB0"
dt = 10
t0 = datetime.datetime(1970, 1, 1)                                                                                                                           
filepath_loc = "./data_loc/"
brem = True
filepath_rem = os.environ["HOME"]+"/keithley2000ro/eos_temp//data/"
filesize = int(3600 / dt)

print("---")

print("trying to connect port %s..." % port)
ser = serial.Serial(port, baudrate=9600, stopbits=1)
print("done!")

print("---\n\n---")

print("detected identity:")
ser.write(b'*IDN?\n') ; print(ser.readline())

print("---\n\n---")

print("setting readout up...")
ser.write(b':CONF:VOLT:DC\n')
ser.write(b':VOLT:DC:RANG:UPP 10\n')
print("done!")

print("---\n\n---")

print("starting readout loop...")
print("close it with CTRL+C")

iloop = 0
while True:
    try:

        # current timestamp
        t = datetime.datetime.now() - t0
        epoch = int(t.total_seconds())

        if iloop%filesize == 0:
            print("\nnext iteration (%d):" % iloop)

            # open output file(s)
            filenamefull_loc = filepath_loc + "%d.txt"%epoch
            print("all data will be written locally in %s" % filenamefull_loc)
            outfile_loc = open(filenamefull_loc, "w")
            if brem:
                filenamefull_rem = filepath_rem + "%d.txt"%epoch
                print("all data will be also synced to remote in %s" % filenamefull_rem)
                outfile_rem = open(filenamefull_rem, "w")

        # current reading
        ser.write(b':READ?\n') ; read0 = ser.readline()
        read = float(read0)

        # score output and wait until next iteration
        outstr = "%d,%s" % (epoch, read)
        print(outstr)
        outfile_loc.write(outstr+"\n")
        outfile_rem.write(outstr+"\n")
        outfile_loc.flush()
        outfile_rem.flush()

        if (iloop+1)%filesize == 0:
            outfile_loc.close()
            if brem:
                outfile_rem.close()

        iloop += 1
        sleep(dt)

    except KeyboardInterrupt:
        print("\nCTRL+C --> Exiting...")
        sys.exit()
