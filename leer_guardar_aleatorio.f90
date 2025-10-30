program leer_guardar_aleatorio
    implicit none
    integer, parameter :: max_datos = 100
    integer :: datos(max_datos)
    integer :: i, j, n_datos, io_status
    character(len=20) :: entrada_nombre = "datos_entrada.txt"
    character(len=50) :: salida_nombre
    integer :: rand_int(8)
    real :: rand_real
    
    ! Inicializar contadores
    n_datos = 0
    
    ! Abrir archivo de entrada
    open(unit=10, file=entrada_nombre, status='old', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se puede abrir el archivo de entrada: ', entrada_nombre
        stop
    end if
    
    ! Leer datos del archivo de entrada
    do i = 1, max_datos
        read(10, *, iostat=io_status) (datos(j), j=n_datos+1, n_datos+3)  ! Suponiendo 3 números por línea
        if (io_status /= 0) exit
        n_datos = n_datos + 3
    end do
    
    close(10)
    
    print *, 'Datos leidos:', n_datos
    do i = 1, n_datos
        print *, 'dato(', i, ') =', datos(i)
    end do
    
    ! Generar nombre aleatorio para el archivo de salida
    call date_and_time(values=rand_int)
    write(salida_nombre, '(A,I0,A,I0,A,I0)') 'datos_salida_', rand_int(6), '_', rand_int(7), '_', rand_int(8)
    
    print *, 'Nombre del archivo de salida:', trim(salida_nombre)
    
    ! Abrir archivo de salida con el nombre generado
    open(unit=20, file=salida_nombre, status='new', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se puede crear el archivo de salida: ', salida_nombre
        stop
    end if
    
    ! Escribir datos en el archivo de salida
    j = 1
    do i = 1, n_datos/3
        write(20, *) datos(j), datos(j+1), datos(j+2)
        j = j + 3
    end do
    
    close(20)
    
    print *, 'Datos guardados en: ', trim(salida_nombre)

end program leer_guardar_aleatorio