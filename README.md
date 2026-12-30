# FPGA Performance Counter (PERFCNT)

Custom IP đo số chu kỳ clock trên FPGA Arty A7-35T, tích hợp với MicroBlaze thông qua AXI4-Lite.

**Báo cáo môn học:** [Tải báo cáo PDF (45 trang)](baocaotkhtn%282%29.pdf)

## Thông tin thiết kế

- Vivado / Vitis 2022.2; FPGA: xc7a35ticsg324-1L (Digilent Arty A7-35).
- 4 kênh đếm độc lập, độ rộng mặc định 32 bit.
- Xung nhịp demo 100 MHz (10 ns/chu kỳ).

## Cấu trúc

- [perfcnt_ip_1_0](perfcnt_ip_1_0/): Custom IP đã đóng gói, component.xml, RTL VHDL, driver C và thiết kế ví dụ.
- [lab_perfcnt_ip](lab_perfcnt_ip/): project Vivado, block design, IP configurations, RTL, testbench, bitstream và XSA.
- [Chương trình kiểm thử MicroBlaze](lab_perfcnt_ip/meter_test/src/main.c).
- [Testbench VHDL](lab_perfcnt_ip/lab_perfcnt_ip.srcs/sim_1/new/tb_perfcnt_core.vhd).
- [Kết quả demo lưu trong project gốc](lab_perfcnt_ip/meter_test/Debug/DEMO_result.txt).

## Mở Vivado
1. Cài Vivado 2022.2 và board files Digilent Arty A7-35.
2. Mở `lab_perfcnt_ip/lab_perfcnt_ip.xpr`.
3. Nếu Vivado báo thiếu IP, mở Settings > IP > Repository, thêm thư mục `perfcnt_ip_1_0` ở cấp gốc repository, rồi Refresh IP Catalog.
4. Mở Block Design `design_1`, Validate Design, Generate Output Products.
5. Nếu cần, tạo HDL Wrapper mới, reset các run cũ, chạy Synthesis, Implementation và Generate Bitstream.
6. Có thể chạy Behavioral Simulation với testbench có sẵn.

## Vitis
Tạo lại platform từ `lab_perfcnt_ip/design_1_wrapper_100MHz.xsa`, chọn MicroBlaze và standalone.
Tạo application và import mã C / linker script trong `meter_test/src`. Các project metadata Vitis cũ được giữ làm tham chiếu; có thể phải chọn lại đường dẫn platform trên máy khác.

Kết quả lưu trong file demo gốc tại 100 MHz:

| Kênh | Chu kỳ | Thời gian (ns) |
| --- | ---: | ---: |
| CH0 | 10 | 100 |
| CH1 | 20 | 200 |
| CH2 | 30 | 300 |
| CH3 | 40 | 400 |

Kết quả trên được trích từ DEMO_result.txt của project gốc, không phải chạy kiểm thử mới.

## Ghi chú
Đây là bản gọn để lưu mã nguồn trên GitHub: loại bỏ cache, nhật ký, backup, BSP và phần lớn output sinh tự động. Giữ lại bitstream, XSA, ELF, HDL wrapper và dữ liệu kiểm thử cần thiết. Đường dẫn IP trong XPR đã được chỉnh cho cấu trúc repository. Chưa build lại bằng Vivado/Vitis trên máy này, cần thực hiện các bước ở trên nếu muốn tái tạo bitstream.
