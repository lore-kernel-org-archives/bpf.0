Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222017;
	b=xpgBHOTIPgrDDp+S3ThV4bWRq5L76ktyca+rb4Zv4eV6o/MikM/s/aUZXJtijqSOVuJo
	 ZlaAgCQ/msDEy9S8b0zXb7QO0dlekgj0jb1wgwvrJupPWNSVqsgN20hgNkODj0yj4MgIc
	 9KuCNDMKcbW7nYQBZXQJPLpAzp5VHwkwes+MGvCl3JAHZt5eu25xk5lNHe/j9Wmm7kLQ/
	 Di2cvGRHHAJ6t8IHbBR3tsWZgQcHcWBe34Gyl8TpoFVPNZgO8a4YTmEh0bz3vezzNtPWE
	 bElYhPYf5kZqf9QnoQL60xASFVhgT5dU3aWwN/Ss1IGuzE60sem82jSDx1RLtzdz78A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nmifenju3zOQPhTwyI8CXz/wLts2WXZJLiFk+qOEgwo=;
	b=vIks1Rc+I6z+q26UKPByVfZqj5mYu72Y/63LI/e0U6TVhvIudDHuRwLgg5yYeq0RQTSy
	 NPl+ponDI+GC19cpkzomgzkkoaRwwKnHmVx2ypRKQJMC+MzeJhoTw6l6CqVsmjWLMSXk/
	 ER+JLOM+jO1IrLA3euPJAkacNJTdrNkjvcGxgK7Mml3H/RM/BUjW4jngYQqYlResa2pTW
	 w/JWTCHqMy+PnOqI/YjNZR1UeL33jBssWldM1+YsOt+FHlyoBQIkRvicrvcQHgSGN0hDN
	 0UwzlqHC3Y6AoyyocII0xvzG1XdEm23LGjuz1MAjesHskKwmynspBTTSYXa6vZvz/vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g22Bv2g;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8682B606A327
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 04:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8682B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0g22Bv2g
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso15521725ad.0
        for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 20:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222017; x=1797826817; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nmifenju3zOQPhTwyI8CXz/wLts2WXZJLiFk+qOEgwo=;
        b=0g22Bv2gVcfsHGluNjSf2x/C8StmCkyzNH9fivMLl3e74nrbh97JQ41N8CbZGyNTW6
         gJK6wHy9yzBU5LBONp5ZIw72NsN2Ra5e4038bRUJ2kGbXUBUOTqLQ6HwgGqy2E2w7LBS
         PpeujE0LtGXpmGXwnnfHFAket7eppae8TUqdHwq39/nOqBj4UNckN/ejukAA/4UK5p7R
         mqmjUMShGwW9auRImOKZ8gMpn2xOnwzuvy3MVzsf8/Rmetmh6fEa5E/OXgwTCi6sYv1u
         fElobZz1Pm2BJcfapqGYjYYzrietpEhi/7/AXEsZS/22C0Dj7ofjNSbkygpHgXKSGVOI
         PhXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222017; x=1797826817;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nmifenju3zOQPhTwyI8CXz/wLts2WXZJLiFk+qOEgwo=;
        b=KbrGJO2thJJv/ITkZtKbBS3wyaUuaxRYbvvZt8f0yXrn7W1UsiPY98k6TifCOg0mF2
         lwq03XdS4flIJvUVzSqsRW9xLy2iKqRt5N6fByXfA2EyaiC6tiDdXetTEdUfkxGTr552
         XxZMbrjkZ483CWz+8N+IKpDwmJaoPRyDZSv/VxP6iTCYnTHssYDWPabcAbQhX8nddp8p
         1lD+zYKebs/UyMvldksh9AirR47/WL1rPTE/xJms58H18KR+Us84ktKEgwUY4p+MB3KI
         IasEHuzx2YJxX+i1yephMClBZKmuImibDvil6yddpyWAyNhYWRqKigxYKz9wzRou0+MS
         hwEA==
X-Forwarded-Encrypted: i=1; AL+hErEfiGKQAFVwX5atMNZeM1KULJoAgZkgtX/boTFKjEtJDk8RsThjj3s0n54Q7/9K+uTq0MQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGruxupfaqTcjtIuZqbgota2ICdCwyxuOIaaIGiRh7KOylDG6h8
	2KsxfKSCB6ytttqmWl1j4EUYNX8MGpnNAMoBGzZXTiBD3gbSBWgrw8cT
X-Gm-Gg: AZFdTZcmA7ogdfEX/70LsfWorJYrZ6tXu29/+u1CmhGg+E7LnFOqgDF+grF8ow7GhMO
	GQRk+h307FBdt3eesgmpf1fhAy2g0d0lZ3CxHIjYhzh/b+w2/hC370srljkDiUkh2vnCOd2V1j6
	tfy/gKi+ZxdUpWxVVCCdq9l30Tui1F7QUacs37OQfuOk3go823GFjr85sazwrKeAJ05KHHV7s2A
	L5N/E1ai+SD7GsQReXx2JwaQfs6qARKx30eNV+OHWqcK7tXuA/cwgg6sDIozRbG+6NYMSVMatxM
	YOt5sCQoj1l+avrKdmWL/VwsnHI2blwT1eY4GhkKqzIy9Y/KDuQzMVaFJ6yn4n4c278VyZkBpTl
	BZcWKOf6iM6/zGH3eun3qtCjyxhN73mcjPN5UnLR0GwYhUwXrRadfahvMBmgpBlrtX4TOHLkCA/
	EQs9jOvieFpiYFP8fmlc4CwMzWr+gsTY3bFkMDr7YSzEQPB6cY+cg8tu/13vKmD70IJbKAgwoIs
	4A0V8dZpJiww4cRYm/A4Sm68MfRMn8BPWUOjlEfNlybsdHEiNg+hzyRpH1KyMPlB6NJ7VYDOGJw
	SZ4HMI/dAEiaZwe2TVagLzzfcWRF3js/uH7TJdBdz/36MNATfV37YptJQHHQfh0HFvg0Oo0t8l3
	DvmsPfZNBaT6EQpY4ZKdZic5gthLMAjq4FJ9SGCEe7sL7k/m+pDGMjfthH5tOT+kYyA==
X-Received: by 2002:a17:903:2311:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f49ad0e1d0mr40405155ad.43.1797222016801;
        Sun, 13 Dec 2026 20:20:16 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b201csm28480905ad.27.2026.12.13.20.20.09
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:20:16 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Suren Baghdasaryan <surenb@google.com>,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next] bpf: Account the map owner allocation to its caller
Date: Mon, 14 Dec 2026 09:50:05 +0530
Message-ID: <20261214042005.3319-1-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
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

bpf_map_owner_alloc() is an inline function in bpf.h that calls
kzalloc_obj(). With CONFIG_MEM_ALLOC_PROFILING the allocation tag is
defined where the kzalloc() macro is expanded, so this allocation is
accounted to the helper's line in the header and not to the function
that asked for it. /proc/allocinfo after a program that refers to a
BPF_MAP_TYPE_PROG_ARRAY map has been loaded:

        64        1 include/linux/bpf.h:2754 func:bpf_map_owner_alloc

bpf.h already notes, for bpf_map_kmalloc_node() and friends, that such
allocators "have to be macros for their allocations to be accounted
separately (to have separate alloc_tag)". Make bpf_map_owner_alloc() a
macro as well. With this patch:

        64        1 kernel/bpf/core.c:3014 func:__bpf_prog_map_compatible

This was noticed during development, when compiling bpf.h on its own,
without the per-file KBUILD_MODNAME, failed in this function: the
allocation tag records the module name. It was confirmed, and the fix
checked, by booting x86_64 defconfig with BPF_SYSCALL and
MEM_ALLOC_PROFILING in QEMU and loading a socket filter program that
refers to a program array map; the lines above are from those two
runs. No kernel change was needed to reproduce it. The BPF selftests
were not run.

Fixes: fd1c98f0ef5c ("bpf: Move bpf map owner out of common struct")
Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
The form Documentation/mm/allocation-profiling.rst describes, a
bpf_map_owner_alloc_noprof() helper under an alloc_hooks() macro, would
do the same. I took the plain macro because bpf.h already uses it for
the other map allocators and it keeps kzalloc_obj(). Happy to send the
other form instead.

Built with GCC 15.2 and Clang 23.1: x86_64 defconfig with BPF_SYSCALL
and MEM_ALLOC_PROFILING, no warnings; allmodconfig kernel/bpf/ with
W=1, no warnings before or after; arm64 defconfig kernel/bpf/core.o
with Clang.

 include/linux/bpf.h | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 2b2d7df14575..415283a909ed 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2749,10 +2749,11 @@ static inline bool bpf_map_flags_access_ok(u32 access_flags)
 	       (BPF_F_RDONLY_PROG | BPF_F_WRONLY_PROG);
 }
 
-static inline struct bpf_map_owner *bpf_map_owner_alloc(struct bpf_map *map)
-{
-	return kzalloc_obj(*map->owner, GFP_ATOMIC);
-}
+/*
+ * This has to be a macro for the allocation to be accounted to the caller
+ * (to have its alloc_tag there).
+ */
+#define bpf_map_owner_alloc(_map)	kzalloc_obj(*(_map)->owner, GFP_ATOMIC)
 
 static inline void bpf_map_owner_free(struct bpf_map *map)
 {

base-commit: 54e3802a0d7f58b8f0c0a79a58d01814961da899
-- 
2.53.0

