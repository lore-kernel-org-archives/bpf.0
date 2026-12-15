Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311089;
	b=ft9+BCNdqfs/qBv2kbUXByqKWlMdC5P9RLgiquk9h9wRx+fARI6VbPVCZAIzcmxPY3Gt
	 eJlU1RlKNqny6P+q6fOkEK2CkbCI06rmFyyIUyNDcY/cqchy3wLut2hM1JE1ax4Q7A5kL
	 9HRUfSwfU28VGvdLCJ7rT/HZ9U7CcTgy0R01kJABQLTZTaLoiPrwX0iawVXszwmrOiCnm
	 NRjlFRYrPg+HQCiA4istBHkap3IDpLyQIx+03dzRxgWV0C7+viwzF1H6LNBQPSQ1QOqW5
	 rGlCNKtvrN7gqmqxdcK3lVeKQvVHAhiMN8XY1VqCc4g2GGcWhJhPTIH3Uw+oRJSE+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BL1pVkS+MT9c9DJs5QhIY+Pz9cV8RAffnNEMyJqs5Vk=;
	b=Ahr0m3WUzGFt1B8GbnBNefA35gEg0dWm4fS4HlECR9xvZui3MwgtPBI+8NZlXcHrQ4Gy
	 AujRNZccFbZRBMyMEn3p74Qs4cuOHhAoAUeU/TW903UEHPOVpZxGOaix/jyT/jqm1mWFi
	 G76EMMCetwHHN4ZlsbVuq5/VsyPu/9cgsT9kwGE10XYggCV+g1QkE/A2G9vuGLZVxLkfL
	 9MBlGouHBDjpbltX4YV0hSTpkrM8XQKb8iJqOHxfftfLwye5R7CDfuUWEDJeuX8Xe3VYY
	 920p6Kyuk//4/D4RVq4w6E2M7k3Phd7GTl2ac2oaIRpSqwOtYAsh1otx2d5vkrULdHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtJLryyW;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB15606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 05:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HtJLryyW
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e647b688a3so450738b3a.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311088; x=1797915888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BL1pVkS+MT9c9DJs5QhIY+Pz9cV8RAffnNEMyJqs5Vk=;
        b=HtJLryyWtU7XIRsnmg5fJhXXFq+PN3tSB265vfHyqnI8ZDok+nqevz/3c4WbG0rE/H
         +v58uIprKSBq4eAGA9Q8t3NyFitRcpJ3ER41n0Y6TztwfLM3We/U6zvleS7S/aATiALw
         3YmdiC+3FYl+O3/xF90IWgek4AKHM7BlM9hxOe//05PLug41kd56tFKXStsDaLyzcWub
         P8LwGhhtpvkDkqBHdfwNILd8yLUlYQudedcKMbsHQ54qlFu3ANfM8eRnpyBuFuuu3NPO
         Hz5omm+u3wd5b714qzxwu6JwOoxUx8mb99FnhCSv6tTJ6FSgr7B7kfbRazAGTzjg99OG
         CqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311088; x=1797915888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BL1pVkS+MT9c9DJs5QhIY+Pz9cV8RAffnNEMyJqs5Vk=;
        b=vCBEOP5+lnRfxp6IAr9X+W9+s3n0EBts0PtsPCm6LfGMYsMCvpAz4WMbV15YlNcjAF
         /kvyI1x1Us+CBzhTm/rYyg16TguiiIaQlA+3WEvCSTGXDVUkv5Wmw4jaLyvAyJeUVt/8
         cbdxiipvxmeoglILLlXqBKMPECxxnhRO7h/am8Fm71F2lAj69jElT2C0SOiY5wbq7MRF
         +te77wLgwgWa5+boml2lhSxl4lDbZO6JjyOjRNPkYniXwMTYbF6UgK/gXslyWYv0V+wW
         RulBQuoE6rDs98g2v6dq1GOLs8hd57Ff6n/mSWXXx0CyWyOHApLTPeunNRAjlJsjKgYb
         POng==
X-Gm-Message-State: AB4q+uFix3jt0ALqCGTa2CnZ0rurcG40gOKM55XZluWSJJJly8Kp0FrW
	oJSyUYKQmH+y7snYW6YQfWylbuK5ssrJJhyz0kWrnOJnNfjonLJBQxN2oligKA==
X-Gm-Gg: AZFdTZc66NL6Of4DC5NtgHndeYt3j+WpaqtMFy432Gcp+6rBibigmN5AvvDx2LkaOjV
	FiS8pab4gr0jfK4MjNkNwv43mqxsO6uRvhG1wtOcfNByl2w7QUPovq6AQ3a0C8+o9ld8mCk7vjS
	AtdDnNZWyZS0MO0xbt3TnxN6SeDcmbA2+vPJJgLg7HgOaDKBosOD+KK+g4npe1kRm9Abzq5/c79
	rTC3ZUVcBYsOuEQopDbpNVCm2KQwxmeQ5wDkWieNJszoWbnCCVJIa+/2ipLRbl0I6odViwM6DfA
	o9rZ+NzRjNDH8WAlChTADsecYw+etZ6BR80pMiozRYEUW7qVVaCk8Af4bt+Gc94jZELnDuSOm/e
	t+XwoOWaTL/NIUNi/+ZM5lc2QkprsXMG4u8o3niyiusceaUbDt+8+u40zz5a00O8dNrc7GAFs4W
	9h73IzHIxs+W6bI6/E/bMTrGg4yDO1Am2z9q0fasPuYbAcGpSOEB1eliJaqlH9mbg876ZTkuGQa
	jAwK7XTIy+zGZskSm2bfE7Q7wjyaDLpjdOur9eNVHS4AqC6LqRB+XYaRbNtil85KO23Tl9HpaHL
	kkAVv37ZLXvc6+iFh+wvISih9Tmtnrlzv4tyC9vqd2VkmR4=
X-Received: by 2002:a17:90b:3ec8:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b931cfded8mr659556a91.28.1797311087839;
        Mon, 14 Dec 2026 21:04:47 -0800 (PST)
Received: from localhost.localdomain ([167.205.22.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm5509115ad.29.2026.12.14.21.04.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:04:47 -0800 (PST)
From: Ahmad Wicaksono <supersonix03@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	broonie@kernel.org,
	linux-kselftest@vger.kernel.org,
	caomingpei@gmail.com,
	alan.maguire@oracle.com,
	paul.houssel@orange.com,
	Ahmad Wicaksono <supersonix03@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH bpf-next 1/2] libbpf: Count modifier steps in btf_dedup_identical_types() depth
Date: Tue, 15 Dec 2026 12:02:54 +0700
Message-ID: <20261215050257.8235-2-supersonix03@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215050257.8235-1-supersonix03@gmail.com>
References: <20261215050257.8235-1-supersonix03@gmail.com>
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

btf_dedup_identical_types() takes a depth limit so that comparing two
type graphs cannot go on forever. For CONST, VOLATILE, RESTRICT, PTR,
TYPEDEF, FUNC and TYPE_TAG, however, it moves on to the referenced types
with "goto recur" and leaves the depth as it is. When both sides reach a
cycle made only of such types, the limit is never hit and btf__dedup()
does not return.

Since commit 3781413465df ("libbpf: Fix BTF dedup to support recursive
typedef definitions") dedup accepts such cycles: Go's "type P *P" gives
typedef P -> PTR -> P. Two copies of P, used by two copies of a struct
that dedup compares before the copies of P are merged, are enough to
reach this loop.

Take one step off the depth on that path too. Dedup then completes: the
copies of P are merged, and the two structs stay apart, as for any types
the structural comparison cannot prove identical.

Fixes: 62e23f183839 ("libbpf: Improve BTF dedup handling of "identical" BTF types")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/bpf/20260908170133.923D41F00A3D@smtp.kernel.org/
Signed-off-by: Ahmad Wicaksono <supersonix03@gmail.com>

---
 tools/lib/bpf/btf.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/lib/bpf/btf.c b/tools/lib/bpf/btf.c
index 189d0496db..671bbf9974 100644
--- a/tools/lib/bpf/btf.c
+++ b/tools/lib/bpf/btf.c
@@ -5191,6 +5191,7 @@ static bool btf_dedup_identical_types(struct btf_dedup *d, __u32 id1, __u32 id2,
 			return false;
 		id1 = t1->type;
 		id2 = t2->type;
+		depth--;
 		goto recur;
 	case BTF_KIND_ARRAY: {
 		struct btf_array *a1, *a2;
-- 
2.43.0

