#include <nvboard.h>
#include <Vtop.h>


static TOP_NAME dut;

void nvboard_bind_all_pins(TOP_NAME* top);


int main() {
  int last_in = -1;

  nvboard_bind_all_pins(&dut);  // 绑定 Verilog 端口和 NVBoard
  nvboard_init();               // 初始化 NVBoard
  while (1) 
  {
    nvboard_update();  // 仍需调用以更新界面
    dut.eval();
    
    if (dut.in != last_in)     //打印也算外部事件触发 可以当作时钟
    {
      printf("in = %d \n",dut.in);
      last_in = dut.in;
    }
  }
}
