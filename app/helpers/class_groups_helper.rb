module ClassGroupsHelper
  def occupancy_pie_chart(class_group)
    occupied = class_group.occupied_count
    capacity = class_group.capacity.to_i
    total = capacity.positive? ? capacity : 1
    occupied_pct = ((occupied.to_f / total) * 100).round(2)
    available_pct = (100 - occupied_pct).round(2)

    tag.svg(viewBox: "0 0 36 36", class: "occupancy-pie", role: "img", aria: { label: "Ocupação da turma" }) do
      safe_join([
        tag.clipPath(id: "occupancy-pie-clip") do
          tag.circle(cx: 18, cy: 18, r: 16)
        end,
        tag.g("clip-path": "url(#occupancy-pie-clip)") do
          safe_join([
            tag.circle(cx: 18, cy: 18, r: 16, fill: "#d9e2ec"),
            tag.circle(
              cx: 18,
              cy: 18,
              r: 15.915,
              fill: "transparent",
              stroke: "#2a9d8f",
              "stroke-width": 32,
              "stroke-dasharray": "#{occupied_pct} #{available_pct}",
              "stroke-dashoffset": 25
            )
          ])
        end,
        tag.circle(cx: 18, cy: 18, r: 9, fill: "#fff"),
        tag.text("#{occupied}/#{capacity}", x: 18, y: 19.5, "text-anchor": "middle", "font-size": 4.5, fill: "#243b53")
      ])
    end
  end
end
