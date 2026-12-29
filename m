Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554608;
	b=gux3dimPuwYgijqg3Jhl8/uleIvhappybbZ20NP9ryZ92n3U4s5q+4nuUhhz1+09iSV9
	 Lum7SoKxMWUN53h1MKDsHvCTkoTGmDaK2d/9cAzkuWlygs/G+oe29B8B94ZbidQ9thCeJ
	 swGWbz8V7tqYq3zjhCHWST6fqHejeqOVca7RvnEdWj1nJMhNwNYIRlvvhMl6R0bwEki4a
	 LXI/h9TX4ZRt9TTAQEApWUhrW07BCJzglt/plWI0oSR9j8I0HG+hYyvTU5YDUtCFgSp0J
	 LEHQD5P5vO8UxJmau4MfSqXapiTtKo4locuq50qMOaTbKI5Gv6Wlr+MrA2mazsCxMfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l1PLZjgiGVWU9zDcabD2DaEt9n1P4y+TUKmdh4y5Tzo=;
	b=XZSTmFajidJeFdCN2Eav9PmIcXu76ctD20hrXnqLZ4ZQmxWaO87MeEot7AIg7RMeqOGi
	 g23aQt9pQkPBuV3SGNbaY+cMqFtJTudqpSJNU1sEIM0jD4q39EKSeqiWCGxONMLp6JpNT
	 UflqoFs/Vr1tU3B9xDlcruW1rvYdPXTGXyy029T7/5eWkEWZUG747XKlojjj0fmz2Ir3a
	 rzsz6y+xJ6s4Q0WSykZwDbfmk7kmJks8QbmhXK21dssNeX4L2nHerMc3lsix/laX5bf2g
	 4hLl3s48gyH6Cd2EVzRRi/cqJfaagDqkdQKGrVyPFypchuEsDiRgrlrPp44j8F1ieTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wrS/ryEY";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FED8606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 14:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FED8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wrS/ryEY
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb6841cc91so1003176a91.3
        for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 06:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554607; x=1799159407; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1PLZjgiGVWU9zDcabD2DaEt9n1P4y+TUKmdh4y5Tzo=;
        b=wrS/ryEYMOx6l7NeA3yMxhm6aZCtUTks0o9cPFBzeh99UNKJjICa4DpOEhaj8Ek9t8
         rjqQJQlEtdOPbChzQ3RlW5ENYo+GPWkkTLb8TR58FmhuYibhTUwCFxu1mnnK1FqW+A1u
         USOHU04tM7MCkTtdwQhguMDHL98YPEwTi0lwwCk4o7ifsNnMBS/liHLB0XSnnIywi/Cv
         x+sQrmCEiKiXyPS6+6T3clmkggZe1Htcoalx7rjwV9DfjiVuMxkK1XrIjCZ5es9j1NIq
         W6VHmKAGSyGLhqRUp8i63ml9a95fZwZKoIsR7wq8hlHp9NwusRmPfECjCtz7kFaz6kyE
         Dgzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554607; x=1799159407;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1PLZjgiGVWU9zDcabD2DaEt9n1P4y+TUKmdh4y5Tzo=;
        b=0O9wKGNkrRhc6dfxu4wh+MvjBx7Z/5dfzzaJcq+dVAsjsfd8rEOcxXKFaI1QG7dJ62
         kXzN+Ruf4MhsGfjsbwZECtbYXxOxWCkZ58dMHvzpZ19aLlQ6uJiCD4DrObsCiWbKWFTQ
         VGd7nBq2IUK2+1TZg8vSN/GjlHY06tI085SWvKgZ5agJS5WYHdzJDK+n6lPjnsuGgaVw
         J9kL2ICUIcU73PEHdoHpp/B3iy7Z+GFW9wEftSepo+Ct39ySbgfeXoggOfhCgS/abauh
         not1M5PCMVc90ILcIpszCZEwXf7CelSlt8XUDfUzGhhdHDPIE7wGwOmca09HBO00tuzi
         Y3SQ==
X-Gm-Message-State: AB4q+uElZ6GgSlAUtQGtBMUv5msxq35nxyvgetwMbSyYUqKjHAKuvjLO
	zJ5+snd+8HGaj1Mzn5JpszjyiyTGBiZhhuNzg/SAR2Gp0DPbP9OopfChg6pH0VP041I=
X-Gm-Gg: AZFdTZfCTgKE178idKJkq7O0FXOiskPWQVaPJbVbmcot6phRmYK+Q8xZDcvI1NmOewY
	KRf+nDGMK4kp5TFHw8RKBgW2MWOLu+3v+CX+zq/4Y7qoqlQ92KL7xGWZnhbkVrojuEhruDFzFeB
	cKyRU6pHJFFFHXLxWjy+49amh1DzZngOYoC8qT6JpN336+xK/76eFDoK+deE6/9uZeyanGuHK4f
	lF+61H/d2IrELVk9yy0lKptwGVMecgjTO7Cmz7+A1BEo/+HvAqNAJwRALJ3O6NUJVF0QSduxk8M
	ptVkxnBGg5CpUT6ns2roirJo9VKnmVamkKDz1BzRAM13Dmj0DUkzcQT87lA02i+RpY/vT8vrN4T
	dhqLLs7RfBUkKMK20ZOjtzoEGYfZAHre1Mhd/iKZxsFMmZvsQwVZOMrSqXpE+iAIx5iMl8D4dr4
	NdXTlK33iWyzSStWcX259zFcMKFPhX8QhkDSBC0JThRAySR7/YHwrkLXrRNq+H79mzI8eP7NXpu
	vSSTIi1qwkuYFpkEfdB5NZ/qNyVEO9z0qmh9oVTAWD7GtSZ3YudoZ39RyeknAAiedmSuvw/FBYF
	vP4pQcwaMqjLLk3Bbo3sxGyHJr0Lv/jtHc7py39Ecv3TnnEQnX0+MxOfXthwuIgw0qMfFPs=
X-Received: by 2002:a17:90b:2745:b0:3bb:f37d:efec with SMTP id 98e67ed59e1d1-3bbf37df3f3mr24385616a91.0.1798554607406;
        Tue, 29 Dec 2026 06:30:07 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm22744118b3a.31.2026.12.29.06.30.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:30:07 -0800 (PST)
From: Junzhe Yu <junzheyu1@gmail.com>
To: bpf@vger.kernel.org
Cc: Martin KaFai Lau <martin.lau@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [BUG] bpf: percpu cgroup storage lookup copies round_up(value_size, 8) bytes per CPU out of a 4-byte-aligned allocation
Date: Tue, 29 Dec 2026 14:30:02 +0000
Message-ID: <20261229223002.850499986-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Hello,

BPF_MAP_LOOKUP_ELEM on a BPF_MAP_TYPE_PERCPU_CGROUP_STORAGE map whose
value_size is not a multiple of 8 leaks 4 bytes of foreign percpu chunk
memory per CPU to userspace, for value_size % 8 in 1..4. The bug has been
there since the map type was introduced (b741f1630346, "bpf: introduce
per-cpu cgroup local storage").

The allocation side sizes each CPU's buffer with the raw value size:

  kernel/bpf/local_storage.c:499-500 (bpf_cgroup_storage_calculate_size)
	} else {
		size = map->value_size;
	...
	storage->percpu_buf = bpf_map_alloc_percpu(map, size, 8, gfp);

The dynamic percpu allocator rounds the request to PCPU_MIN_ALLOC_SIZE
(4 bytes on x86_64, mm/percpu.c:1773) and, on __GFP_ZERO, zeroes exactly
those ALIGN(value_size, 4) bytes (mm/percpu.c:1900). So a value_size of 1
gets a 4-byte, fully zeroed allocation.

The lookup side copies more than that:

  kernel/bpf/local_storage.c:206-210 (bpf_percpu_cgroup_storage_copy)
	size = round_up(_map->value_size, 8);
	for_each_possible_cpu(cpu) {
		copy_map_value_long(_map, value + off,
				    per_cpu_ptr(storage->percpu_buf, cpu));
		off += size;
	}

copy_map_value_long() copies round_up(map->value_size, 8) bytes
(include/linux/bpf.h). The in-kernel comment above the loop ("per_cpu
areas are zero-filled ... so copying rounded areas will not leak any
kernel data") assumes the allocation covers the rounded size, but it does
not: for value_size % 8 in 1..4, round_up(value_size, 8) is 4 bytes
larger than what was allocated and zeroed. The other percpu map types
avoid exactly this by allocating the rounded size -- array_map_alloc()
uses elem_size = round_up(value_size, 8) (kernel/bpf/arraymap.c:93),
htab percpu maps likewise (kernel/bpf/hashtab.c:2711).

Reproduced on c44104f3642d (v7.4-rc3-803), KASAN build, as root in a QEMU
guest: fill freed percpu slots with a 0xBB marker (percpu array maps,
value then close), create a percpu cgroup storage map with value_size=1,
attach a CGROUP_SOCK program that uses it to the root cgroup, and call
BPF_MAP_LOOKUP_ELEM. The kernel returns, per CPU:

  00 00 00 00 bb bb bb bb

Bytes 4..7 are outside the allocation and are the planted marker --
un-zeroed percpu chunk memory (contents of freed or neighbouring percpu
allocations), copied verbatim to userspace. With value_size=5, where the
allocation covers the full rounded size, the padding comes back all zero,
which pins the mechanism. Generic KASAN does not instrument percpu
memory, so nothing splats.

Fix (one line, what the other percpu map types do):

Program-side bpf_get_local_storage() accesses stay bounded by value_size
(verifier), so the larger allocation changes nothing else.
kernel/bpf/local_storage.c is identical on master ec4bfec84a86
(2026-12-29).

The trigger needs the privileges to create the map and attach a cgroup
program, so this is a leak to a privileged user; the exposure is 4 bytes
per CPU of uninitialised percpu memory per lookup.

I can send the reproducer and the full log if you want them.

Thanks,
Junzhe Yu
junzheyu1@gmail.com

Fixes: b741f1630346 ("bpf: introduce per-cpu cgroup local storage")
---
 kernel/bpf/local_storage.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)


  Fixes: b741f1630346 ("bpf: introduce per-cpu cgroup local storage")

diff --git a/kernel/bpf/local_storage.c b/kernel/bpf/local_storage.c
index 2cfbdde..cb0bc98 100644
--- a/kernel/bpf/local_storage.c
+++ b/kernel/bpf/local_storage.c
@@ -497,7 +497,7 @@ static size_t bpf_cgroup_storage_calculate_size(struct bpf_map *map, u32 *pages)
 		*pages = round_up(sizeof(struct bpf_cgroup_storage) + size,
 				  PAGE_SIZE) >> PAGE_SHIFT;
 	} else {
-		size = map->value_size;
+		size = round_up(map->value_size, 8);
 		*pages = round_up(round_up(size, 8) * num_possible_cpus(),
 				  PAGE_SIZE) >> PAGE_SHIFT;
 	}
