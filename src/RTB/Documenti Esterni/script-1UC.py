import re

with open("Analisi_dei_requisiti.typ", "r", encoding="utf-8") as f:
  text = f.read()


def decrement_uc(match):
  prefix = match.group(1)  # "UC", "uc", "@uc", "<uc"
  num = int(match.group(2))
  if num >= 28:
    return f"{prefix}{num - 1}"
  return match.group(0)


# Aggiorna solo UC/uc seguiti da numero, senza toccare i percorsi delle immagini (.svg)
updated = re.sub(r"(?<!/)(\b[uU][cC])(\d+)\b", decrement_uc, text)

with open("analisi_requisiti_aggiornato.typ", "w", encoding="utf-8") as f:
  f.write(updated)