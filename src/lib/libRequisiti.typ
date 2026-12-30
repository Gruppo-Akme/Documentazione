// Modulo opzionale per il tracciamento dei requisiti di progetto (Akme Group)

#let get-req-by-id = (lista, id) => {
  if lista != none {
    lista.find(item => item.id == id)
  } else {
    none
  }
}

// ============================================================================
// Gestione automatica della numerazione degli Use Case (Single Source of Truth)
// ============================================================================

#let uc-counter = counter("use-case")

#let format-uc(nums) = {
  if nums.len() == 1 {
    "UC" + str(nums.at(0))
  } else {
    "UC" + str(nums.at(0)) + "." + str(nums.at(1))
  }
}

#let uc(id, titolo, sub: false) = {
  if not sub {
    uc-counter.step(level: 1)
  } else {
    uc-counter.step(level: 2)
  }

  context {
    let code = format-uc(uc-counter.get())
    let lvl = if not sub { 4 } else { 5 }
    [#heading(level: lvl)[#code — #titolo]#label(id)]
  }
}

#let setup-uc(body) = {
  show ref: it => {
    let el = it.element
    if el != none and el.func() == heading and str(it.target).starts-with("uc_") {
      let code = format-uc(uc-counter.at(el.location()))
      link(el.location(), code)
    } else {
      it
    }
  }
  body
}

#let uc-diagram(path, ..args) = context {
  let svg = read(path)
  let matches = svg.matches(regex("\{\{(uc_[a-z0-9_]+)\}\}"))
  let keys = ()
  for m in matches {
    let k = m.captures.at(0)
    if k not in keys {
      keys.push(k)
    }
  }
  for k in keys {
    let results = query(label(k))
    if results.len() > 0 {
      let code = format-uc(uc-counter.at(results.first().location()))
      svg = svg.replace("{{" + k + "}}", code)
    }
  }
  image(bytes(svg), format: "svg", ..args)
}

