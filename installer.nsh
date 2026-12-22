!macro customInstall
  WriteRegStr HKCR "Software\Classes\Applications\${PRODUCT_FILENAME}" "DefaultIcon" "$INSTDIR\${PRODUCT_FILENAME},0"

  ; --- Add the installation folder to Windows Defender exclusions ---
  ; The installer runs elevated (perMachine), so Add-MpPreference has the
  ; rights it needs. This step runs synchronously: setup only finishes once
  ; it has completed. A failure here (e.g. Defender disabled / managed by
  ; policy) is logged but does NOT abort the installation.
  DetailPrint "Adding Activity Tracker folder to Windows Defender exclusions..."

  nsExec::ExecToLog 'powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "try { Add-MpPreference -ExclusionPath \"$INSTDIR\" -ErrorAction Stop; Write-Output \"Defender exclusion added: $INSTDIR\" } catch { Write-Output \"Could not add Defender exclusion.\" }"'
  Pop $0
  DetailPrint "Defender exclusion step finished (exit code: $0)."
!macroend
