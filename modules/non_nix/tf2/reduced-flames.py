"""Restore the vanilla Dragon's Fury effects in the no-flames particle mod.

Usage: reduced-flames.py <casual-pre-loader source> <mod folder> <out dir>

Writes a particle mod without the Dragon's Fury systems, so that tf2-preload
fills them in from vanilla. The mod also hides some flames with a transparent
flamethrowerfire102 texture, which the vanilla fireball uses too, so the texture
is left out and those systems lose their emitters instead.
"""

import sys
from pathlib import Path

casual_pre_loader, mod, out = sys.argv[1:]
sys.path.insert(0, casual_pre_loader)

from core.operations.pcf_rebuild import extract_elements, get_pcf_element_names
from valve_parsers import PCFFile

DRAGONS_FURY = ("projectile_fireball", "dragons_fury", "muzzle_dragons_fury")

pcf = PCFFile(Path(mod) / "particles" / "flamethrower.pcf").decode()
kept = [n for n in get_pcf_element_names(pcf) if not n.startswith(DRAGONS_FURY)]
pcf = extract_elements(pcf, kept)

for system in pcf.get_elements_by_type("DmeParticleSystemDefinition"):
    material = pcf.get_attribute_value(system, "material") or b""
    if b"flamethrowerfire102." in material and b"emitters" in system.attributes:
        kind, _ = system.attributes[b"emitters"]
        system.attributes[b"emitters"] = (kind, [])

target = Path(out) / "particles" / "flamethrower.pcf"
target.parent.mkdir(parents=True)
pcf.encode(target)
