# Consulta o status do RetroArch e tenta ler 1 byte de um endereço candidato.
# Envia apenas GET_STATUS e READ_CORE_MEMORY para loopback; nunca escreve memória.
$ErrorActionPreference = 'Stop'
function Send-NciCommand {
    param([string]$CommandText)
    $client = New-Object System.Net.Sockets.UdpClient
    $client.Client.ReceiveTimeout = 3000
    try {
        $bytes = [System.Text.Encoding]::ASCII.GetBytes($CommandText)
        [void]$client.Send($bytes, $bytes.Length, '127.0.0.1', 55355)
        $remote = [System.Net.IPEndPoint]::new([System.Net.IPAddress]::Any, 0)
        $response = $client.Receive([ref]$remote)
        return [System.Text.Encoding]::ASCII.GetString($response)
    }
    catch [System.Net.Sockets.SocketException] {
        if ($_.Exception.SocketErrorCode -eq [System.Net.Sockets.SocketError]::TimedOut) {
            return 'TIMEOUT: sem resposta de 127.0.0.1:55355 em 3 segundos.'
        }
        return ('SOCKET_ERROR: ' + $_.Exception.Message)
    }
    finally {
        $client.Close()
    }
}
$status = Send-NciCommand 'GET_STATUS'
Write-Output ('STATUS: ' + $status)
if ($status -match 'CONTENTLESS') {
    Write-Output 'Leitura de RAM ignorada: RetroArch informou que não há conteúdo carregado.'
}
elseif ($status -match '^GET_STATUS (PAUSED|PLAYING)') {
    $memory = Send-NciCommand 'READ_CORE_MEMORY 7E0558 1'
    Write-Output ('MEMORY: ' + $memory)
}
else {
    Write-Output 'Leitura de RAM ignorada: não foi possível confirmar conteúdo carregado.'
}
