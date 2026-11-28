# Testa apenas a resposta VERSION da NCI do RetroArch em loopback.
# Não lê nem escreve memória e não envia comandos de controle do jogo.
$ErrorActionPreference = 'Stop'
$client = New-Object System.Net.Sockets.UdpClient
$client.Client.ReceiveTimeout = 3000
try {
    $bytes = [System.Text.Encoding]::ASCII.GetBytes('VERSION')
    [void]$client.Send($bytes, $bytes.Length, '127.0.0.1', 55355)
    $remote = [System.Net.IPEndPoint]::new([System.Net.IPAddress]::Any, 0)
    $response = $client.Receive([ref]$remote)
    Write-Output ([System.Text.Encoding]::ASCII.GetString($response))
}
catch [System.Net.Sockets.SocketException] {
    if ($_.Exception.SocketErrorCode -eq [System.Net.Sockets.SocketError]::TimedOut) {
        Write-Output 'Sem resposta do RetroArch em 127.0.0.1:55355 dentro de 3 segundos.'
    }
    else {
        Write-Output ('Falha de socket: ' + $_.Exception.Message)
    }
}
finally {
    $client.Close()
}
