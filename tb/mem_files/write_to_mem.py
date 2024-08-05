WB_MEM_DEPTH = 100
DATA_MEM_DEPTH = 200

WB_MEM_SADDR = 0
DATA_MEM_SADDR = WB_MEM_DEPTH

f_wb = open(r"tb/mem_files/weight_bias.mem", "w")
f_data = open(r"tb/mem_files/data.mem", "w")

for i in range(WB_MEM_SADDR, WB_MEM_SADDR+WB_MEM_DEPTH):
    f_wb.write(f"{i:08X}\n")

for i in range(DATA_MEM_SADDR, DATA_MEM_SADDR+DATA_MEM_DEPTH):
    f_data.write(f"{i:08X}\n")

f_wb.close()
f_data.close()