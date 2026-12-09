Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841183;
	b=1FAvmF0gARO8Ocl/pjVQYEZm77nT1P7z8kNl+lX94TPj6rr72JynwWx8/7aScitn0W/a
	 3SJm1vxAX6yaWHiYIxqYbKaPZWeCm6vxPlBi2lFOQTHfaS8Tq1CpC6C7738rK/BcF9Vx1
	 mw8ZmhDKXkf6wgFzNbqehBCiQo/IUwNg/JaEV2vKLXzK3vZGalCnPVLBV12nSRbs1QI5R
	 dG+B/nHe0k1sV2ZCkclj+zJxjJpR6LIUiN/nwVxdyUf+5g0anVUKcjeIhauC65qfgqoVx
	 O03N/vjtoYg7n+KG0uYuhxJXv7yM91XXSoFmh8qWwF1WdWGQ0B/OUNz/HD09rxRGJgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/4q4j3k7ASbN/mQ+pfolvBJr+QnmS/AOTF2GJqPpFQQ=;
	b=xshLVg68r6s1rS7FvZYBqqPazzbo8dNxJpfCSlq1qGF08vbi/Ib53PErWNqZ+1z1dnod
	 Sj1nAQqzn/OZymBirR5oPtP5IsaYoCYgpoiidTJqCpPZn67F/nj0FZSEkX1OGUktV2QYq
	 bMz786TyumI/Ztw6jR9pguWGAlyTY0Xu7BXilz/D1zz59uIvTt306KkmnZ5havCGsxfEc
	 lbTmyyyhQbD6GtaA0DNmzIBmjfwky2TIMwLxw6QPjPf0wQjs1HNAuOuqpxDTHLBr5w7jA
	 Dl6+v9EnuZgg62zlvINQUH4FkjY/7+brKOXn6pRCNvgYBjPMIFdJ15I/QHxCcC12tVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=phWPnUZ8;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AE7606A698
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 18:33:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AE7606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--bgardon.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=phWPnUZ8
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57eec0f63e8so1139755b6e.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 10:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796841182; x=1797445982; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/4q4j3k7ASbN/mQ+pfolvBJr+QnmS/AOTF2GJqPpFQQ=;
        b=phWPnUZ85fHFhviaxtF9jo5pciSrsz2MEB0prK7GgCsoOyoje/DCeITN5sEJeOUOoA
         KuL0p8SP6E+dKAdlCBoWIXQfoV49e9eTfhMZaylON3n71MiEb7kDsJfi/hPsGkacsbRv
         wgpDCEmaMC6ImDwuhxGNKmrm519ZyVrXcXDDSJXilWrY/83/P5DQn5QwxPKY1NXVWxNA
         7v4r/98U3ErevtwI9aCfKNTZueRIEDsypLx0Zjzk9/yzW5SH/jSxB/wxI+M8n3Z1YuQe
         pwIsHrggtY4Ff2UkMo2WOzLDjKICKgrDWTARqVIS1uO6LU+kn2AhP6/xHlzTJFRjLoo5
         Gu4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841182; x=1797445982;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/4q4j3k7ASbN/mQ+pfolvBJr+QnmS/AOTF2GJqPpFQQ=;
        b=oWH4kVoO4hyvkrLw0Q5VVHZs2nb8VXrlTtn8WGftcrbzFOw5fa4hduFI6aRNTEAtrI
         3c6d7HYXmYOEiFdYZ3mU+qXr8iFONDWEYfWE0EN0/+GvHmE1YqWg2H3zEZ3iPcfBhBey
         AAgGfvKzFrljfMb/YHV+PSTHMnTl5wQZyo9QVxp9JCOuff91wyw6KuSRDSdesyg34U8O
         FFQtsgaagRsbmenKH3t+w5M2BNDIMssZYkByPqFL8le+wG14EGWB33xOM/zlWSH9O1Cn
         +zOko+LG4Iunt3KwP88gk+wbTl9FNdX+Js76LCFzPXGG3KbXixhGS6yUb+VWa+zwWFhr
         1Y/g==
X-Forwarded-Encrypted: i=1; AL+hErEN+eCL+E1ZxN7pT7ZeJviZHUReGqUBJafhXjB3MCpjOwKm5qEpyJUvxWj9WCyDQDJOvhE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9c5f4JkrR4bSukVFg3IMkx8IzyDfujz5wk/2rSc1sPBN7P8GJ+
	DNrWPNb0ptHA7/9313Ehk88Vbjkk/A+V5kW1CdQFwl73FtIjYVALS+Py2lDL7zFxZALptAtaP5N
	Nvp86fdk2wg==
X-Received: from ilbep2-n2.prod.google.com ([2002:a05:6e02:2a02:20b0:524:772:9afe])
 (user=bgardon job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1819:b0:57e:c959:7910
 with SMTP id 5614622812f47-57f93d61343mr2874508b6e.13.1796841181730; Wed, 09
 Dec 2026 10:33:01 -0800 (PST)
Date: Wed,  9 Dec 2026 10:32:21 -0800
In-Reply-To: <20261209183232.2129429-1-bgardon@google.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209183232.2129429-1-bgardon@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209183232.2129429-3-bgardon@google.com>
Subject: [PATCH bpf-next v5 02/13] bpf: fix -Wunused-value warning in
 register_bpf_struct_ops() stub
From: Ben Gardon <bgardon@google.com>
To: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>
Cc: JP Kobryn <jp.kobryn@linux.dev>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, Josh Don <joshdon@google.com>, 
	Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, Chuyi Zhou <zhouchuyi@bytedance.com>, 
	Yafang Shao <laoar.shao@gmail.com>, Lian Wang <lianux.mm@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ben Gardon <bgardon@google.com>, 
	kernel test robot <lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"

When CONFIG_BPF_JIT is disabled, the register_bpf_struct_ops() stub
macro casts st_ops to (void *) instead of (void), causing GCC to emit
-Wunused-value ("statement with no effect") under W=1 when a built-in
caller invokes register_bpf_struct_ops() on a !CONFIG_BPF_JIT config
(such as nios2-allmodconfig).

Cast to (void) to silence the warning.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203132803.GZKi3lWU-lkp@intel.com/
Signed-off-by: Ben Gardon <bgardon@google.com>
---
v4 -> v5:
- New prep patch fixing W=1 -Wunused-value warning on !CONFIG_BPF_JIT
  configs such as nios2-allmodconfig (kernel test robot).
---
 include/linux/bpf.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 96e249bd00fb..b0efd2d4b3ea 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2493,7 +2493,7 @@ int bpf_struct_ops_desc_init(struct bpf_struct_ops_desc *st_ops_desc,
 void bpf_map_struct_ops_info_fill(struct bpf_map_info *info, struct bpf_map *map);
 void bpf_struct_ops_desc_release(struct bpf_struct_ops_desc *st_ops_desc);
 #else
-#define register_bpf_struct_ops(st_ops, type) ({ (void *)(st_ops); 0; })
+#define register_bpf_struct_ops(st_ops, type) ({ (void)(st_ops); 0; })
 static inline bool bpf_try_module_get(const void *data, struct module *owner)
 {
 	return try_module_get(owner);
-- 
2.56.1.987.g2ec0ab4260-goog

