<#
.SYNOPSIS
 Kurzbeschreibung
.DESCRIPTION
 Lange Beschreibung
.PARAMETER EventId
 Gibt an was abgefragt wird:
 4624 Anmeldung
 4625 fehlgeschlagene Anmeldung
 4634 Abmeldung
.EXAMPLE
 get-eventlog.ps1 -EventId 4634

   Index Time          EntryType   Source                 InstanceID Message
   ----- ----          ---------   ------                 ---------- -------
 1047529 Dez 17 15:39  SuccessA... Microsoft-Windows...         4634 Ein Konto wurde abgemeldet....
 1047528 Dez 17 15:39  SuccessA... Microsoft-Windows...         4634 Ein Konto wurde abgemeldet....
 1047527 Dez 17 15:39  SuccessA... Microsoft-Windows...         4634 Ein Konto wurde abgemeldet....
 1047524 Dez 17 15:39  SuccessA... Microsoft-Windows...         4634 Ein Konto wurde abgemeldet....
 1047521 Dez 17 15:39  SuccessA... Microsoft-Windows...         4634 Ein Konto wurde abgemeldet....
.LINK
https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_comment_based_help?view=powershell-5.1
#>
[cmdletBinding()]
param(
[Parameter(Mandatory=$true)]
[int]$EventId,

[int]$Newest = 5
)

Write-Verbose -Message "Gibt optionale zusätzliche Ausgaben aus, wenn das skript mit -verbose aufgerufen wurde"

Get-EventLog -LogName Security | Where-Object EventId -eq $EventId | Select-Object -First $Newest

