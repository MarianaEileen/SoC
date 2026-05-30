# SoC

1. Descripción de cada Módulo
El procesador está diseñado bajo una arquitectura segmentada de manera funcional en módulos independientes descritos en Verilog HDL:

Program Counter (program_counter): Registro de 32 bits encargado de almacenar la dirección actual de la instrucción que se va a ejecutar. Cuenta con un reset asíncrono que fuerza el estado inicial del procesador a 32'h00000000.

Instruction Memory (instruction_memory): Memoria ROM de 32 palabras de ancho encargada de almacenar las instrucciones del programa. Utiliza un direccionamiento alineado por palabras dividiendo la dirección de entrada mediante un desplazamiento a la derecha (addr >> 2). Está inicializada con instrucciones seguras (NOP = 32'h00000013) para prevenir estados indeterminados en zonas de memoria vacías.

Control Unit (control_unit): El cerebro combinacional del procesador. Decodifica el opcode de la instrucción de entrada (bits [6:0]) y genera las señales de control síncronas necesarias (reg_write, mem_to_reg, alu_src, etc.) para direccionar el camino de datos. Cuenta con un estado seguro por defecto (default) para evitar la inferencia de latches.

Register File (register_file): Banco de registros lógicos que permite la lectura simultánea de dos registros fuente (rs1 y rs2) y la escritura síncrona en un registro destino (rd) al activarse la señal de habilitación de escritura.

Immediate Generator (immediate_generator): Módulo encargado de extraer los bits correspondientes al valor inmediato dentro de la instrucción y extender sus signos correspondientes a 32 bits, adaptándose según el formato del tipo de instrucción leído.

ALU Control (alu_control): Unidad de control secundaria que recibe la señal combinacional alu_op de la unidad principal y los bits de funciones de la instrucción (funct3 y el bit 5 de funct7) para mapear y determinar la operación aritmética o lógica exacta que ejecutará la ALU principal.

Branch Comparator (branch_comparator): Bloque comparador encargado de evaluar en tiempo real los datos provenientes del banco de registros para determinar condiciones de salto condicional (emitiendo banderas lógicas como eq o neq).

ALU Core (alu): Unidad Aritmético Lógica principal. Realiza operaciones matemáticas fundamentales (Suma, Resta, AND, OR, etc.) utilizando los operandos seleccionados por el multiplexor de entrada a partir del control provisto por alu_ctrl.

Data Memory (data_memory): Bloque de memoria RAM síncrono encargado de las operaciones de lectura (lw) y escritura (sw) de datos dinámicos durante la ejecución del programa.

Adders (adder): Unidades sumadoras dedicadas dentro del sistema. Una calcula permanentemente la dirección secuencial (PC + 4) y la otra computa la dirección objetivo de saltos condicionales (PC + Inmediato).

<img width="1836" height="569" alt="{B69E2AF1-4845-4AC5-B8F4-97B029B482A3}" src="https://github.com/user-attachments/assets/1ceae9b9-0d07-44e5-959b-971663db2c7c" />

<img width="1553" height="740" alt="{6DF8C771-EC3A-4907-BFB4-17A722AB1EA1}" src="https://github.com/user-attachments/assets/a86f5da7-d0c3-43c4-8c16-a9717c208edc" />
