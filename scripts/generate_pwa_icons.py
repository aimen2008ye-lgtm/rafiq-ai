import os
import struct
import zlib

def make_png(width, height, color_rgb):
    # Minimal pure Python PNG generator (zero external dependencies)
    def png_chunk(tag, data):
        return struct.pack('>I', len(data)) + tag + data + struct.pack('>I', zlib.crc32(tag + data) & 0xffffffff)

    header = b'\x89PNG\r\n\x1a\n'
    ihdr = png_chunk(b'IHDR', struct.pack('>IIBBBBB', width, height, 8, 2, 0, 0, 0)) # 8-bit RGB
    
    # Generate image pixels (gradient or background with shield)
    raw_data = bytearray()
    r, g, b = color_rgb
    for y in range(height):
        raw_data.append(0) # filter type none
        # create circular or rounded emblem
        for x in range(width):
            dx = x - width / 2
            dy = y - height / 2
            dist = (dx * dx + dy * dy) ** 0.5
            if dist < width * 0.44:
                # Golden/Amber emblem inside
                if dist < width * 0.28:
                    raw_data.extend(b'\xf5\x9e\x0b') # Amber 500
                else:
                    raw_data.extend(b'\x02\x84\xc7') # Sky 600
            else:
                raw_data.extend(bytes([r, g, b]))

    idat = png_chunk(b'IDAT', zlib.compress(bytes(raw_data)))
    iend = png_chunk(b'IEND', b'')
    return header + ihdr + idat + iend

out_dir = os.path.join('artifacts', 'rafiq-ai', 'public')
os.makedirs(out_dir, exist_ok=True)

# 192x192 PNG
with open(os.path.join(out_dir, 'icon-192.png'), 'wb') as f:
    f.write(make_png(192, 192, (15, 23, 42))) # Slate 900 background

# 512x512 PNG
with open(os.path.join(out_dir, 'icon-512.png'), 'wb') as f:
    f.write(make_png(512, 512, (15, 23, 42)))

print('Successfully generated PWA icon-192.png and icon-512.png!')
