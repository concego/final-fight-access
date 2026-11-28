# Aguarda para permitir devolver o foco ao RetroArch e consulta somente GET_STATUS.
# Não lê/escreve memória e não envia comandos de controle do jogo.
$ErrorActionPreference = 'Stop'
Write-Output 'Troque para a janela do RetroArch agora; o GET_STATUS será enviado em 5 segundos.'
Start-Sleep -Seconds 5
$client = New-Object System.Net.Sockets.UdpClient
$client.Client.ReceiveTimeout = 5000
try {
    $bytes = [System.Text.Encoding]::ASCII.GetBytes('GET_STATUS')
    [void]$client.Send($bytes, $bytes.Length, '127.0.0.1', 55355)
    $remote = [System.Net.IPEndPoint]::new([System.Net.IPAddress]::Any, 0)
    $response = $client.Receive([ref]$remote)
    Write-Output ([System.Text.Encoding]::ASCII.GetString($response))
}
catch [System.Net.Sockets.SocketException] {
    if ($_.Exception.SocketErrorCode -eq [System.Net.Sockets.SocketError]::TimedOut) {
        Write-Output 'Sem resposta do RetroArch em 127.0.0.1:55355 dentro de 5 segundos.'
    }
    else {
        Write-Output ('Falha de socket: ' + $_.Exception.Message)
    }
}
finally {
    $client.Close()
}
