generate
if (TW == 32'd1729) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 3;
assign t4 = t2 + t5;
assign t6 = t4 << 6;
assign t1 = t0 + t6;
end else if (TW == 32'd2580) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t5 = t3 << 7;
assign t2 = t3 + t5;
assign t1 = t2 << 2;
end else if (TW == 32'd3289) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 3;
assign t4 = t2 + t5;
assign t7 = t2 << 3;
assign t6 = t7 - t0;
assign t8 = t4 << 8;
assign t1 = t8 - t6;
end else if (TW == 32'd2642) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t6 = t3 << 3;
assign t5 = t0 + t6;
assign t7 = t3 << 8;
assign t2 = t5 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd630) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t5 = t3 << 6;
assign t2 = t5 - t3;
assign t1 = t2 << 1;
end else if (TW == 32'd1897) begin
assign t3 = t0 << 3;
assign t2 = t3 - t0;
assign t5 = t2 << 4;
assign t4 = t5 - t2;
assign t6 = t2 << 8;
assign t1 = t4 + t6;
end else if (TW == 32'd848) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 2;
assign t5 = t0 + t6;
assign t7 = t3 << 4;
assign t2 = t5 + t7;
assign t1 = t2 << 4;
end else if (TW == 32'd1062) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 4;
assign t5 = t3 + t6;
assign t7 = t0 << 9;
assign t2 = t5 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd1919) begin
assign t3 = t0 << 4;
assign t2 = t3 - t0;
assign t4 = t2 << 7;
assign t1 = t4 - t0;
end else if (TW == 32'd193) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t4 = t2 << 6;
assign t1 = t0 + t4;
end else if (TW == 32'd797) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 3;
assign t4 = t0 + t5;
assign t6 = t4 << 5;
assign t1 = t6 - t2;
end else if (TW == 32'd2786) begin
assign t4 = t0 << 4;
assign t3 = t4 - t0;
assign t6 = t0 << 2;
assign t5 = t3 - t6;
assign t7 = t5 << 7;
assign t2 = t7 - t3;
assign t1 = t2 << 1;
end else if (TW == 32'd3260) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 4;
assign t5 = t6 - t0;
assign t7 = t3 << 8;
assign t2 = t5 + t7;
assign t1 = t2 << 2;
end else if (TW == 32'd569) begin
assign t3 = t0 << 3;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t0 + t5;
assign t6 = t4 << 6;
assign t1 = t6 - t2;
end else if (TW == 32'd1746) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 5;
assign t5 = t0 + t6;
assign t7 = t5 << 3;
assign t2 = t5 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd296) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t5 = t0 << 5;
assign t2 = t3 + t5;
assign t1 = t2 << 3;
end else if (TW == 32'd2447) begin
assign t3 = t0 << 3;
assign t2 = t0 + t3;
assign t5 = t2 << 4;
assign t4 = t5 - t0;
assign t6 = t2 << 8;
assign t1 = t4 + t6;
end else if (TW == 32'd1339) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 4;
assign t4 = t2 + t5;
assign t6 = t4 << 6;
assign t1 = t6 - t2;
end else if (TW == 32'd1476) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 4;
assign t5 = t6 - t0;
assign t7 = t3 << 7;
assign t2 = t7 - t5;
assign t1 = t2 << 2;
end else if (TW == 32'd3046) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 4;
assign t5 = t6 - t3;
assign t7 = t3 << 9;
assign t2 = t7 - t5;
assign t1 = t2 << 1;
end else if (TW == 32'd56) begin
assign t3 = t0 << 3;
assign t2 = t3 - t0;
assign t1 = t2 << 3;
end else if (TW == 32'd2240) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t5 = t0 << 5;
assign t2 = t3 + t5;
assign t1 = t2 << 6;
end else if (TW == 32'd1333) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 2;
assign t4 = t0 + t5;
assign t7 = t2 << 4;
assign t6 = t7 - t4;
assign t8 = t6 << 5;
assign t1 = t8 - t6;
end else if (TW == 32'd1426) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 3;
assign t5 = t6 - t0;
assign t7 = t5 << 5;
assign t2 = t7 - t5;
assign t1 = t2 << 1;
end else if (TW == 32'd2094) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 3;
assign t5 = t6 - t0;
assign t7 = t0 << 10;
assign t2 = t5 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd535) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 3;
assign t4 = t5 - t0;
assign t6 = t0 << 9;
assign t1 = t4 + t6;
end else if (TW == 32'd2882) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 4;
assign t5 = t6 - t3;
assign t7 = t5 << 5;
assign t2 = t0 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd2393) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 3;
assign t4 = t5 - t0;
assign t7 = t2 << 4;
assign t6 = t7 - t2;
assign t8 = t6 << 5;
assign t1 = t8 - t4;
end else if (TW == 32'd2879) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 4;
assign t4 = t5 - t2;
assign t6 = t4 << 6;
assign t1 = t6 - t0;
end else if (TW == 32'd1974) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t6 = t0 << 5;
assign t5 = t6 - t0;
assign t7 = t5 << 5;
assign t2 = t7 - t3;
assign t1 = t2 << 1;
end else if (TW == 32'd821) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 2;
assign t4 = t0 + t5;
assign t7 = t2 << 4;
assign t6 = t2 + t7;
assign t8 = t6 << 4;
assign t1 = t4 + t8;
end else if (TW == 32'd289) begin
assign t3 = t0 << 3;
assign t2 = t0 + t3;
assign t4 = t2 << 5;
assign t1 = t0 + t4;
end else if (TW == 32'd331) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 4;
assign t4 = t5 - t2;
assign t6 = t2 << 6;
assign t1 = t4 + t6;
end else if (TW == 32'd3253) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t2 + t5;
assign t7 = t2 << 4;
assign t6 = t2 + t7;
assign t8 = t6 << 6;
assign t1 = t8 - t4;
end else if (TW == 32'd1756) begin
assign t4 = t0 << 3;
assign t3 = t4 - t0;
assign t6 = t0 << 3;
assign t5 = t0 + t6;
assign t7 = t3 << 6;
assign t2 = t7 - t5;
assign t1 = t2 << 2;
end else if (TW == 32'd1197) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 4;
assign t4 = t2 + t5;
assign t6 = t4 << 6;
assign t1 = t6 - t4;
end else if (TW == 32'd2304) begin
assign t3 = t0 << 3;
assign t2 = t0 + t3;
assign t1 = t2 << 8;
end else if (TW == 32'd2277) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 8;
assign t4 = t5 - t2;
assign t6 = t4 << 3;
assign t1 = t4 + t6;
end else if (TW == 32'd2055) begin
assign t3 = t0 << 3;
assign t2 = t3 - t0;
assign t4 = t0 << 11;
assign t1 = t2 + t4;
end else if (TW == 32'd650) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t5 = t3 << 6;
assign t2 = t3 + t5;
assign t1 = t2 << 1;
end else if (TW == 32'd1977) begin
assign t3 = t0 << 3;
assign t2 = t3 - t0;
assign t5 = t0 << 5;
assign t4 = t5 - t0;
assign t6 = t4 << 6;
assign t1 = t6 - t2;
end else if (TW == 32'd2513) begin
assign t3 = t0 << 4;
assign t2 = t3 - t0;
assign t5 = t0 << 6;
assign t4 = t2 + t5;
assign t6 = t4 << 5;
assign t1 = t6 - t2;
end else if (TW == 32'd632) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t5 = t3 << 4;
assign t2 = t5 - t0;
assign t1 = t2 << 3;
end else if (TW == 32'd2865) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 6;
assign t4 = t5 - t0;
assign t6 = t4 << 4;
assign t1 = t6 - t4;
end else if (TW == 32'd33) begin
assign t2 = t0 << 5;
assign t1 = t0 + t2;
end else if (TW == 32'd1320) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t5 = t3 << 5;
assign t2 = t3 + t5;
assign t1 = t2 << 3;
end else if (TW == 32'd1915) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 7;
assign t4 = t5 - t0;
assign t6 = t4 << 2;
assign t1 = t4 + t6;
end else if (TW == 32'd2319) begin
assign t3 = t0 << 3;
assign t2 = t0 + t3;
assign t5 = t0 << 4;
assign t4 = t5 - t0;
assign t6 = t2 << 8;
assign t1 = t4 + t6;
end else if (TW == 32'd1435) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t2 << 3;
assign t4 = t2 + t5;
assign t6 = t4 << 5;
assign t1 = t6 - t2;
end else if (TW == 32'd807) begin
assign t3 = t0 << 3;
assign t2 = t3 - t0;
assign t5 = t0 << 5;
assign t4 = t5 - t2;
assign t6 = t4 << 5;
assign t1 = t2 + t6;
end else if (TW == 32'd452) begin
assign t4 = t0 << 3;
assign t3 = t4 - t0;
assign t5 = t3 << 4;
assign t2 = t0 + t5;
assign t1 = t2 << 2;
end else if (TW == 32'd1438) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 4;
assign t5 = t6 - t3;
assign t7 = t5 << 4;
assign t2 = t7 - t0;
assign t1 = t2 << 1;
end else if (TW == 32'd2868) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 4;
assign t5 = t6 - t3;
assign t7 = t5 << 4;
assign t2 = t7 - t3;
assign t1 = t2 << 2;
end else if (TW == 32'd1534) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t5 = t3 << 8;
assign t2 = t5 - t0;
assign t1 = t2 << 1;
end else if (TW == 32'd2402) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t6 = t3 << 4;
assign t5 = t6 - t3;
assign t7 = t5 << 4;
assign t2 = t0 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd2647) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 3;
assign t4 = t5 - t0;
assign t7 = t2 << 4;
assign t6 = t4 + t7;
assign t8 = t2 << 9;
assign t1 = t6 + t8;
end else if (TW == 32'd2617) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 3;
assign t4 = t5 - t0;
assign t7 = t2 << 3;
assign t6 = t0 + t7;
assign t8 = t6 << 6;
assign t1 = t8 - t4;
end else if (TW == 32'd1481) begin
assign t3 = t0 << 3;
assign t2 = t0 + t3;
assign t5 = t0 << 5;
assign t4 = t5 - t2;
assign t6 = t4 << 6;
assign t1 = t2 + t6;
end else if (TW == 32'd648) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t5 = t3 << 4;
assign t2 = t0 + t5;
assign t1 = t2 << 3;
end else if (TW == 32'd2474) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t6 = t0 << 2;
assign t5 = t6 - t0;
assign t8 = t3 << 3;
assign t7 = t5 + t8;
assign t9 = t3 << 8;
assign t2 = t9 - t7;
assign t1 = t2 << 1;
end else if (TW == 32'd3110) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 4;
assign t5 = t3 + t6;
assign t7 = t3 << 9;
assign t2 = t5 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd1227) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 2;
assign t4 = t0 + t5;
assign t7 = t2 << 4;
assign t6 = t4 + t7;
assign t8 = t4 << 8;
assign t1 = t8 - t6;
end else if (TW == 32'd910) begin
assign t4 = t0 << 3;
assign t3 = t4 - t0;
assign t5 = t3 << 6;
assign t2 = t3 + t5;
assign t1 = t2 << 1;
end else if (TW == 32'd17) begin
assign t2 = t0 << 4;
assign t1 = t0 + t2;
end else if (TW == 32'd2761) begin
assign t3 = t0 << 3;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t0 + t5;
assign t7 = t4 << 2;
assign t6 = t2 + t7;
assign t8 = t6 << 6;
assign t1 = t4 + t8;
end else if (TW == 32'd583) begin
assign t3 = t0 << 3;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t0 + t5;
assign t6 = t4 << 6;
assign t1 = t2 + t6;
end else if (TW == 32'd2649) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 3;
assign t4 = t0 + t5;
assign t7 = t2 << 4;
assign t6 = t4 + t7;
assign t8 = t2 << 9;
assign t1 = t6 + t8;
end else if (TW == 32'd1637) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 2;
assign t4 = t0 + t5;
assign t7 = t2 << 4;
assign t6 = t2 + t7;
assign t8 = t6 << 5;
assign t1 = t4 + t8;
end else if (TW == 32'd723) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 4;
assign t4 = t5 - t2;
assign t6 = t2 << 8;
assign t1 = t6 - t4;
end else if (TW == 32'd2288) begin
assign t4 = t0 << 3;
assign t3 = t0 + t4;
assign t5 = t3 << 4;
assign t2 = t5 - t0;
assign t1 = t2 << 4;
end else if (TW == 32'd1100) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 4;
assign t5 = t0 + t6;
assign t7 = t5 << 4;
assign t2 = t3 + t7;
assign t1 = t2 << 2;
end else if (TW == 32'd1409) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t2 + t5;
assign t6 = t4 << 7;
assign t1 = t0 + t6;
end else if (TW == 32'd2662) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 2;
assign t5 = t0 + t6;
assign t8 = t3 << 4;
assign t7 = t3 + t8;
assign t9 = t5 << 8;
assign t2 = t7 + t9;
assign t1 = t2 << 1;
end else if (TW == 32'd3281) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 6;
assign t4 = t0 + t5;
assign t6 = t4 << 4;
assign t1 = t4 + t6;
end else if (TW == 32'd233) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 3;
assign t4 = t5 - t0;
assign t6 = t0 << 8;
assign t1 = t6 - t4;
end else if (TW == 32'd756) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t5 = t3 << 6;
assign t2 = t5 - t3;
assign t1 = t2 << 2;
end else if (TW == 32'd2156) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 3;
assign t5 = t3 + t6;
assign t7 = t0 << 9;
assign t2 = t5 + t7;
assign t1 = t2 << 2;
end else if (TW == 32'd3015) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t5 - t0;
assign t7 = t2 << 4;
assign t6 = t7 - t0;
assign t8 = t6 << 6;
assign t1 = t4 + t8;
end else if (TW == 32'd3050) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 3;
assign t5 = t3 + t6;
assign t7 = t3 << 9;
assign t2 = t7 - t5;
assign t1 = t2 << 1;
end else if (TW == 32'd1703) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 3;
assign t4 = t2 + t5;
assign t7 = t2 << 3;
assign t6 = t7 - t0;
assign t8 = t4 << 7;
assign t1 = t6 + t8;
end else if (TW == 32'd1651) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 4;
assign t4 = t5 - t2;
assign t6 = t4 << 7;
assign t1 = t6 - t4;
end else if (TW == 32'd2789) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 3;
assign t4 = t5 - t0;
assign t7 = t2 << 4;
assign t6 = t4 + t7;
assign t8 = t6 << 5;
assign t1 = t2 + t8;
end else if (TW == 32'd1789) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t5 - t0;
assign t6 = t4 << 8;
assign t1 = t6 - t2;
end else if (TW == 32'd1847) begin
assign t3 = t0 << 3;
assign t2 = t3 - t0;
assign t5 = t2 << 3;
assign t4 = t5 - t0;
assign t6 = t2 << 8;
assign t1 = t4 + t6;
end else if (TW == 32'd952) begin
assign t4 = t0 << 3;
assign t3 = t4 - t0;
assign t5 = t3 << 4;
assign t2 = t3 + t5;
assign t1 = t2 << 3;
end else if (TW == 32'd1461) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 2;
assign t4 = t0 + t5;
assign t7 = t4 << 4;
assign t6 = t7 - t4;
assign t8 = t2 << 9;
assign t1 = t8 - t6;
end else if (TW == 32'd2687) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 3;
assign t4 = t5 - t2;
assign t6 = t4 << 7;
assign t1 = t6 - t0;
end else if (TW == 32'd939) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 6;
assign t4 = t5 - t2;
assign t6 = t4 << 4;
assign t1 = t6 - t2;
end else if (TW == 32'd2308) begin
assign t4 = t0 << 3;
assign t3 = t0 + t4;
assign t5 = t3 << 6;
assign t2 = t0 + t5;
assign t1 = t2 << 2;
end else if (TW == 32'd2437) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t2 << 2;
assign t4 = t5 - t0;
assign t6 = t4 << 7;
assign t1 = t2 + t6;
end else if (TW == 32'd2388) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t6 = t0 << 5;
assign t5 = t3 + t6;
assign t7 = t5 << 4;
assign t2 = t3 + t7;
assign t1 = t2 << 2;
end else if (TW == 32'd733) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 3;
assign t4 = t5 - t0;
assign t6 = t4 << 5;
assign t1 = t6 - t2;
end else if (TW == 32'd2337) begin
assign t3 = t0 << 3;
assign t2 = t0 + t3;
assign t5 = t0 << 5;
assign t4 = t0 + t5;
assign t6 = t2 << 8;
assign t1 = t4 + t6;
end else if (TW == 32'd268) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t5 = t0 << 6;
assign t2 = t3 + t5;
assign t1 = t2 << 2;
end else if (TW == 32'd641) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t4 = t2 << 7;
assign t1 = t0 + t4;
end else if (TW == 32'd1584) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t5 = t3 << 5;
assign t2 = t3 + t5;
assign t1 = t2 << 4;
end else if (TW == 32'd2298) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 3;
assign t5 = t0 + t6;
assign t7 = t5 << 7;
assign t2 = t7 - t3;
assign t1 = t2 << 1;
end else if (TW == 32'd2037) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t2 + t5;
assign t6 = t0 << 11;
assign t1 = t6 - t4;
end else if (TW == 32'd3220) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t6 = t3 << 2;
assign t5 = t3 + t6;
assign t7 = t5 << 5;
assign t2 = t3 + t7;
assign t1 = t2 << 2;
end else if (TW == 32'd375) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t0 + t5;
assign t6 = t2 << 7;
assign t1 = t6 - t4;
end else if (TW == 32'd2549) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 4;
assign t4 = t5 - t2;
assign t6 = t2 << 9;
assign t1 = t6 - t4;
end else if (TW == 32'd2090) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 3;
assign t5 = t6 - t3;
assign t7 = t0 << 10;
assign t2 = t5 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd1645) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t5 - t0;
assign t7 = t2 << 5;
assign t6 = t4 + t7;
assign t8 = t6 << 4;
assign t1 = t8 - t2;
end else if (TW == 32'd1063) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t2 << 3;
assign t4 = t5 - t0;
assign t6 = t0 << 10;
assign t1 = t4 + t6;
end else if (TW == 32'd319) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t4 = t2 << 6;
assign t1 = t4 - t0;
end else if (TW == 32'd2773) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t2 + t5;
assign t7 = t0 << 5;
assign t6 = t4 + t7;
assign t8 = t4 << 8;
assign t1 = t8 - t6;
end else if (TW == 32'd757) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t2 + t5;
assign t6 = t2 << 8;
assign t1 = t6 - t4;
end else if (TW == 32'd2099) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t2 << 4;
assign t4 = t2 + t5;
assign t6 = t0 << 11;
assign t1 = t4 + t6;
end else if (TW == 32'd561) begin
assign t3 = t0 << 4;
assign t2 = t0 + t3;
assign t4 = t2 << 5;
assign t1 = t2 + t4;
end else if (TW == 32'd2466) begin
assign t4 = t0 << 3;
assign t3 = t0 + t4;
assign t6 = t3 << 3;
assign t5 = t3 + t6;
assign t7 = t3 << 7;
assign t2 = t5 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd2594) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t6 = t0 << 4;
assign t5 = t0 + t6;
assign t7 = t3 << 8;
assign t2 = t5 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd2804) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 3;
assign t5 = t3 + t6;
assign t7 = t5 << 6;
assign t2 = t7 - t3;
assign t1 = t2 << 2;
end else if (TW == 32'd1092) begin
assign t4 = t0 << 4;
assign t3 = t0 + t4;
assign t5 = t0 << 8;
assign t2 = t3 + t5;
assign t1 = t2 << 2;
end else if (TW == 32'd403) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 4;
assign t4 = t5 - t2;
assign t6 = t4 << 5;
assign t1 = t6 - t4;
end else if (TW == 32'd1026) begin
assign t3 = t0 << 9;
assign t2 = t0 + t3;
assign t1 = t2 << 1;
end else if (TW == 32'd1143) begin
assign t3 = t0 << 3;
assign t2 = t0 + t3;
assign t4 = t2 << 7;
assign t1 = t4 - t2;
end else if (TW == 32'd2150) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 4;
assign t5 = t3 + t6;
assign t7 = t0 << 10;
assign t2 = t5 + t7;
assign t1 = t2 << 1;
end else if (TW == 32'd2775) begin
assign t3 = t0 << 2;
assign t2 = t3 - t0;
assign t5 = t0 << 3;
assign t4 = t5 - t0;
assign t7 = t2 << 6;
assign t6 = t7 - t4;
assign t8 = t6 << 4;
assign t1 = t8 - t6;
end else if (TW == 32'd886) begin
assign t4 = t0 << 2;
assign t3 = t0 + t4;
assign t6 = t0 << 3;
assign t5 = t6 - t0;
assign t7 = t5 << 6;
assign t2 = t7 - t3;
assign t1 = t2 << 1;
end else if (TW == 32'd1722) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t3 << 3;
assign t5 = t3 + t6;
assign t7 = t5 << 5;
assign t2 = t7 - t3;
assign t1 = t2 << 1;
end else if (TW == 32'd1212) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 4;
assign t5 = t3 + t6;
assign t7 = t5 << 4;
assign t2 = t7 - t0;
assign t1 = t2 << 2;
end else if (TW == 32'd1874) begin
assign t4 = t0 << 4;
assign t3 = t4 - t0;
assign t6 = t0 << 3;
assign t5 = t3 + t6;
assign t7 = t3 << 6;
assign t2 = t7 - t5;
assign t1 = t2 << 1;
end else if (TW == 32'd1029) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t4 = t0 << 10;
assign t1 = t2 + t4;
end else if (TW == 32'd2110) begin
assign t4 = t0 << 5;
assign t3 = t4 - t0;
assign t5 = t0 << 10;
assign t2 = t3 + t5;
assign t1 = t2 << 1;
end else if (TW == 32'd2935) begin
assign t3 = t0 << 3;
assign t2 = t0 + t3;
assign t5 = t0 << 5;
assign t4 = t5 - t2;
assign t6 = t4 << 7;
assign t1 = t6 - t2;
end else if (TW == 32'd885) begin
assign t3 = t0 << 2;
assign t2 = t0 + t3;
assign t5 = t0 << 6;
assign t4 = t5 - t2;
assign t6 = t4 << 4;
assign t1 = t6 - t4;
end else if (TW == 32'd2154) begin
assign t4 = t0 << 2;
assign t3 = t4 - t0;
assign t6 = t0 << 2;
assign t5 = t0 + t6;
assign t8 = t3 << 4;
assign t7 = t5 + t8;
assign t9 = t0 << 10;
assign t2 = t7 + t9;
assign t1 = t2 << 1;
end
endgenerate
