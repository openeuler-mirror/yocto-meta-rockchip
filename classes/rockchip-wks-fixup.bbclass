# Plain .wks files are used directly from the layer checkout, which may be
# read-only for the build user. Redirect them into WORKDIR so that tasks
# editing the wks file (do_fixup_wks) can work on a writable copy, matching
# what image_types_wic.bbclass already does for .wks.in templates.

python () {
    import os

    if d.getVar('USING_WIC') != '1':
        return

    wks = d.getVar('WKS_FULL_PATH', False)
    if not wks:
        return

    wks = d.expand(wks)
    if wks.endswith('.in') or not os.path.exists(wks):
        return

    d.setVar('RK_WKS_SOURCE', wks)
    d.setVar('WKS_FULL_PATH', os.path.join(d.getVar('WORKDIR'), os.path.basename(wks)))
    d.setVar('WKS_FILE_CHECKSUM', '${RK_WKS_SOURCE}:True')
}