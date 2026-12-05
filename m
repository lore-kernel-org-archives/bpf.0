Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432735;
	b=2qb/Drru4areBqDRfbOplwxpZ7SV5x//AR6hPEkk1DCBVHXzbGLijlAVIBauhJ7ESjvd
	 jBTiLuvR3Ejl57ncGgG280MJyzQv7xB1TjesFUFnApL18uZ9hukPPjP6pT9SvmWGw2idc
	 TWNS4E5xZYj79mVr4HulklbbXX5rffaRkvKrZN+ZdzAkiX+qbayRA9UczS0hlAma7DUjW
	 XoUAJk8bUoRIxajnom6hIdNx9cypyxhHcP7oD9Ree0ME/u2nIKZFbRF4LFbyVHJq9f9Om
	 e7kCqLSy2LTBKC5tSoccr1ReTRn4vVm+0qdSnGtqzSxlHa0vdcosdsYIL/ONT1rRW+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8iZ0U4ac7TNwH/QkzYj8XiYINge6F35naMpHVgEZZso=;
	b=OX8Wf9VLBCcFV3E0gtAjetgNyCzFsCV2qlbHVSOYq15pIB+UlRg3LZy1h3PWU6naCa1W
	 hkowQaeP9b0/KIAgEIRLOfzcVo3eWI9XWa03/VQcCib56/0wLL8bvPOgkUL3NbbvoUHC+
	 b5CWFNKGnj3345RGcA3IGhBQwicSYbJ+NI5AyplE/ikc6nxY5pLQk62n2CMyaWnknA/wY
	 DblGiB2nVpfB+5ya3SUevh7nsgCmGufZc/KoBdB1yz4bgz3GsSBhplYnpqX3/MTZ4SRR1
	 oJjGgRXSG3dqIyIb8DjOrYfsfzELurU0f6iQDg/fQ+B/1T3a2YgZcPpxPoNDG3h5NFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhPcWRfK;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD24606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD24606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jhPcWRfK
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso11167805ad.0
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432734; x=1797037534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8iZ0U4ac7TNwH/QkzYj8XiYINge6F35naMpHVgEZZso=;
        b=jhPcWRfKHZaaUEfawotOxoOaA8iY6R8kW76Mp6w8TO9ewjDCk/VnLCmBWgqIfJHo87
         aw3Rw8+m0soYeygxwr/u7Q4MgzfJRRIg98XzNaLX2ZLo1MTEKKliEe4Njyu1K3cEca6C
         hwG5rNA7bXPdKYeZKWmzskQQWQox5l/C1hy10kXBWyg+ZR0fvico6OsoH4DPn3lcgO+/
         jQXcdYeNByySl+iVV3V2yR4y+3Lm79tj2rPMPBuUBoLjt9LBR255BpTMPuql8NoVpsk7
         QChWsiN8o4kpGnEskBfDmlAs6gaqQ+TM5oVRsPfuEBTJEowWbLBbg6dDQOm4hl879tei
         QQWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432734; x=1797037534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8iZ0U4ac7TNwH/QkzYj8XiYINge6F35naMpHVgEZZso=;
        b=i5ux7qkHyNeyE9G24ioD8VOQTNRl9Ku8uAetSSu2SJNVF8Ft8iwyG9+CaqzDEerFu0
         0KiSeoaCyRvTSXSXVHI37iJLRZ+KWIoPV/h+U+xDRH8NP3yMIAE9p3YlReCCfqb/Pr9W
         B5LjW/MzACio2LI6tx2arRGE8g3/vakW/Qn4ptJLMHQV4Px0f66d54stkg8dDpVwcjdg
         dBIO7IPc7QPYvbB1IjZoF+5TRusSy6SDYPwr51JDfhOiUu+pGGQI5F73TgtHbDZWHsKu
         xNoRHj6OYVj0Bf6kJMRK1SGkZ6/SNrqq03G50LEDpC97+ZXHUnWlsJ6xyoEOY2rQjist
         VWAg==
X-Gm-Message-State: AB4q+uHEBK0vSEH9m5TVCAWOKqvNKUsUZBimbC4fzT0gQX1s81NENEwD
	gU3xUtYuQBV6lEl7VkKEO9yGDFYLU+NaTCde89f5mT9pbvYMB0HCluAE/A7ZBA==
X-Gm-Gg: AZFdTZesDwxcCzMgZ1f0iGvVumjK9lIsSm5h1Xf4JC4eEe2S8Gfd3CkV7Bpbt9zwkwv
	OgQyuhsCfq1rJuyNE0LIXbXaUv2pGrgWzTXkIwFWR9EGrICSBs4QP5nypKJn56P6gRNUP8UhhH3
	yN38fT5wol3s9TBYvobDZiO0qoHgm14IM6B9OqoVo+lpEMBm+R7Aq9vGvcBq8ujcz9lHNTCM7HA
	zZlDuTsFeJYRP61ZYrgBxsv1DRFs5RyZv+MdCbiLbGWcm4yy6ZVHKB+KP495Z0A0ly/0zAGXvRj
	w48jLZDNqUMrUSWJ3nt6CrzC537nBHNSC+ZYSNfUPLNNcxsMny+dqu0R6iphYfwHDw5YfZ44+Ts
	h25gUuEhW+08hNMaLGQw+Im8M9gwtCLROr+wsuvm/HvdBQsbSU9iSdTjWBJhdvqw6Ci6nUzy1pT
	FYYvYSBw0f/ELc744zeSHbqeKYGzb2HcTI6DczulrXIuHRvc1yZPvr0zBqAgLoYt0df4VTcFnZH
	fF+rw+Y9hpDUkhFfKd/dwvSjbr7ze+Z1WEONWZL1grn510884HNTIGZlHFXuKbBmXsEuz+OS82A
	0/+ZpWf8OG/qP4E0Ii4Izfrjm1QXLp9VJNxerq9ASaK2wUWtnSn92Rh3iPfALbFg7OVv6lKoAIv
	a/puQ/Y2wHb9wtZMW1kruV/WzPRl8wFJmB423igSzq7QzFETiTygGhcMLDa+Px627h0OWc/YUid
	s=
X-Received: by 2002:a17:903:18a:b0:2df:aae1:4905 with SMTP id d9443c01a7336-2f1ba2ca48emr25659095ad.26.1796432734133;
        Fri, 04 Dec 2026 17:05:34 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793e77csm20641345ad.43.2026.12.04.17.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:05:33 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 2/4] libbpf: Do not map an arena in gen_loader
Date: Sat,  5 Dec 2026 01:05:17 +0000
Message-ID: <20261205010519.2565529-3-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
References: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Alexei Starovoitov <ast@kernel.org>

When the loader is generated there is no arena yet. libbpf maps
the placeholder fd at map_extra in the process that generates it.
"bpftool gen skeleton -L" dies with SIGBUS when the arena has variables.
Skip the mapping.

Refuse what the loader cannot do. Nobody maps the arena while the loader
runs, so its address has to be in map_extra and it cannot have variables.
The map of a jump table is created by the process that generates
the loader. Its fd is valid only there and a signature doesn't cover its
content.

As before, the loader binds no arena: an insn has to refer to it.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 tools/lib/bpf/libbpf.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 9ff6a580078d..2b188e64e356 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -5940,7 +5940,7 @@ bpf_object__create_maps(struct bpf_object *obj)
 				err = bpf_object__populate_internal_map(obj, map);
 				if (err < 0)
 					goto err_out;
-			} else if (map->def.type == BPF_MAP_TYPE_ARENA) {
+			} else if (map->def.type == BPF_MAP_TYPE_ARENA && !obj->gen_loader) {
 				map->mmaped = mmap((void *)(long)map->map_extra,
 						   bpf_map_mmap_sz(map), PROT_READ | PROT_WRITE,
 						   map->map_extra ? MAP_SHARED | MAP_FIXED : MAP_SHARED,
@@ -6625,6 +6625,11 @@ static int create_jt_map(struct bpf_object *obj, struct bpf_program *prog, struc
 	__u64 *jt;
 	__u32 i;
 
+	if (obj->gen_loader) {
+		pr_warn("prog '%s': gen_loader does not support jump tables\n", prog->name);
+		return -EOPNOTSUPP;
+	}
+
 	map_fd = find_jt_map(obj, prog, sym_off);
 	if (map_fd >= 0)
 		return map_fd;
@@ -10241,10 +10246,21 @@ static void bpf_object_post_load_cleanup(struct bpf_object *obj, bool force)
 static int bpf_object_check_gen_loader(struct bpf_object *obj)
 {
 	struct bpf_program *prog;
+	struct bpf_map *map;
 
 	if (!obj->gen_loader)
 		return 0;
 
+	/* nobody maps an arena before the programs are loaded */
+	bpf_object__for_each_map(map, obj) {
+		if (map->def.type != BPF_MAP_TYPE_ARENA || !map->autocreate ||
+		    (map->map_extra && !obj->arena_data))
+			continue;
+		pr_warn("map '%s': gen_loader needs an arena with map_extra and no variables\n",
+			map->name);
+		return -EOPNOTSUPP;
+	}
+
 	/*
 	 * gen_loader only records programs loaded by bpf_object__load_progs(),
 	 * which skips MANUAL ones.
-- 
2.55.0

