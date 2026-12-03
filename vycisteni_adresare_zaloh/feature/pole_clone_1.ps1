cls
# priklad na $pole.clone()

$puvodni = @(1, 2, 3)
$odkaz = $puvodni

$odkaz[0] = 99 # pole se ovlivnujou navzajem( dve ruzny reference na stejnou oblast v pameti )
Write-Host -ForegroundColor yellow $puvodni[0] # vypise 99 (zmenilo se i puvodni pole)
Write-Host -ForegroundColor yellow $odkaz[0]


#  .clone()
$puvodni_2 = @("a", "b", "c")
$kopie = $puvodni_2.Clone() # neni poze reference na stejne ale nova kopie jinde v pameti pocitace

$kopie[0] = "z" # nezmeni to nic na $puvodni_2
Write-Host -ForegroundColor cyan $puvodni_2[0] # je porad stejne (zustala stejna)
Write-Host -ForegroundColor cyan $kopie[0]

sleep 10

