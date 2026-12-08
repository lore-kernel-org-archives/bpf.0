Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721622;
	b=dXYFYkT0hgRnTrRk6teSmEfxLWbjacMyiWG/tE0DvsYtCVwHldg4vskno0k5EzX9euQc
	 IjmWdxIJA97oabRCtaPskKXcWMVj+qdHaygwJ5wZskCYEe9l5aCe06NUBzouoMv2V2Key
	 ZEHUNp7AdFyoYGtNyvQzEEWnc8xPsdl7pmr5uOjCV80WWX3T89gt4QcbgekjWyLxA/3pF
	 4mKPluoeJbdRVoh3kl/+nLLSU7mn1gGWGmSaVsYirDgAOG4vpxxUCHMAim+9PjGxwfdnR
	 vDGvfU70KuiAXSFlR+xT51dTBPCHhtaOPiqIEMYFmBicn48a1ZtGHcnpAyM5g5IUrPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MFFD0RzmanZQI6F5FYoVnk/VZRmIyM4Vm3trfWKE+yU=;
	b=lopqyHjuQv6wF2ddeE6376zcaM0BX9t8QfFq9D71yjjoCb8XBv8fyQtdoVnq5aLKeucx
	 +P+6NngBBTE/T3JdBuLM4yt4tgGZZCY6A2jkq9r5oXwb0ZJGg+GDl7QU0LhBvruRWjz1m
	 2ghPPiX1dri6KdH2fZR0eF1hXF4/slror/EvORyWDMO/EgdUDbswFvRHGDYkGEN3L+PUR
	 JgIWFgIl0GYRNW1AHCD92NUUF5dB4RIrCM8XmWz5M3r8iXYEHHfsqCN3EzlXtBycaeBGB
	 06FeaJnTviKjp1CfVW0e0qagaC3oCxv9IuT+4nzykwAvOPDCixbn4Q/89HuXWTQdzdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+RwA+N9;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA96606A32F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 09:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA96606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+RwA+N9
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2995728f8f.2
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 01:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721620; x=1797326420; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MFFD0RzmanZQI6F5FYoVnk/VZRmIyM4Vm3trfWKE+yU=;
        b=S+RwA+N9qsgS3b4YVd7qHsLjc2Rq0fhnCvzMvjW7E1nO5eADtdXUQLBK50tpbDbbsK
         1kB8aYl26RllhQgvHcWOqFzpL7tWMG0Zkc/77UuRurwYEU+bYAJ1L0lqvSQR8d2XJCQB
         0r0fCgD7Qdz4rPvDYvW4gGHF09LTv1fe6XBf5PC5AHjgtw/ahIp+m5Y8wXDACZPUjSED
         GGJO8yyT1WsCJRW4GHaXt8I/irDLpCQd43CX+C1fKq0n7Z9uE1ElBo3+agO/BsZu170V
         NtGTIX7AbqiTVLHlXgUpsZ0BQD5W9zlD2da6AIM9/unmfFM+imTtUewCJrzhHy8kb2Qn
         f/pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721620; x=1797326420;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MFFD0RzmanZQI6F5FYoVnk/VZRmIyM4Vm3trfWKE+yU=;
        b=XabrdsGKd4RtriEV2emTC9N57MY18E3INnwbYnuTgIe6Rv1tshEc0x7QraYVFVAHR7
         vxpIiYwtLEER0K42ONrwiAYPwwDEL3b+IsrQpSh/zyI0HTsCvzl8IZzj5mZEjdSLJujn
         vMEjl9FNNTKNjDcQhFt9FI+eMKJVTqFRfSH1SSvSeq+qpZyiXXvWM4Dy1ZHmo7YmsN0a
         QS/Xm/tDcr1H3iJQ6VkphQLVz1U2WLUY/6svD3hGv2e9IJBRcMDRyBqSveX/eCy6xqJb
         cuXlKX7rRJLpH9wycuV4IuLVIgdskQCZQQjM+zjnosNP6WSAmt/lwTkI4mg1TvXrhqGQ
         2OLw==
X-Gm-Message-State: AB4q+uGdA+Frunnx+cGP00lukW9nhGhUnDi1gCnH0HeIWEY06tqn43cs
	NFbXjIm6poKoZcPdKz1Q2uEq4Ixygz0Lz6u6u3wFWgAm5Zy4Aqb5HYRRd3fSD4/p
X-Gm-Gg: AZFdTZf45R4kBvEFtU+yDXGd9eqLN7DgkPJsqzso5d65lvQjUiVSkhY0L8Tog+BDPxR
	TeQJFjUo3nlg5QzaQxglCTshUjiBt3uMLLYrGC1n/8hQULCbl47IiqhQWR4cE7KQh6/86Rr1mXv
	PaNPHWX8XJHw7QH/jopO0o1B+gpq5NlJJIV5Eq7mAfHzw3v5jBd5uCxVxwCD5aEod6JQobUqFzO
	QlHAC4+momteZeyKcv+fjKHknkrAETDYrbBjSS5tqFtHDVJydT5vDLUdxZlwpfPjGZYtWpoHWiC
	KcH/05/kEDT7et1pDvP0eKmD1sCK/hsVqfQ5h6XSc9FzTtTBmcdyeDRjUIvK8PX2tjOtCenhnLJ
	Zodj4pAo8alOYag3dnEqYynNAm8ISP1/xn5hyCbcVoJGcnQiK51njk3CIAx/yxt0zu8MzwtTSm2
	T3pOlgWCgwm5D41X68rAbnEcFeMBlsPgzreFSQCH7SqJXltutRunQGxy0JXxjDb+iTlfmryQe1+
	9iBfsTNWCld6J8h+sMcu/L5I/UV4P4HQJ8Q6WZlZQ03XLjrO62ORZRg3NGCmaQWgRIywXFZm6WU
	ivugYbQ5Ats5ZxdQMAx8sXe0DCJ2oNuQvUVw/54c1bBRSZ0=
X-Received: by 2002:a05:6000:2282:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4d1ea3be884mr28974160f8f.31.1796721620369;
        Tue, 08 Dec 2026 01:20:20 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm28673100f8f.23.2026.12.08.01.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:20:19 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: bpf@vger.kernel.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Viktor Malik <vmalik@redhat.com>
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v4 bpf-next 2/5] bpf: Use the prototype of a module function in multi links
Date: Tue,  8 Dec 2026 09:32:05 +0000
Message-ID: <20261208093209.291091-3-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208093209.291091-1-a.s.protopopov@gmail.com>
References: <20261208093209.291091-1-a.s.protopopov@gmail.com>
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

A tracing multi program loaded with the BTF of a module gets the IDs
of its targets with its link. bpf_check_attach_btf_id_multi() takes
the prototype from the ID, but the address of the function of the
same name in the module. Remap the IDs as at load. A vmlinux ID and
the ID of the module function of the same name are then one target,
and check_dup_ids() refuses the link.

Fixes: aef4dfa790b2 ("bpf: Add bpf_trampoline_multi_attach/detach functions")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 kernel/trace/bpf_trace.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 2031c3727320..908135a368d2 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3918,6 +3918,11 @@ int bpf_tracing_multi_attach(struct bpf_prog *prog, const union bpf_attr *attr,
 		}
 	}
 
+	for (int i = 0; i < cnt; i++) {
+		ids[i] = btf_remap_func_id(prog->aux->attach_btf, ids[i]);
+		cond_resched();
+	}
+
 	err = check_dup_ids(ids, cookies, cnt, log);
 	if (err)
 		goto error;
-- 
2.43.0

