Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352952;
	b=i6ov4d/NhdOTgc53m2uOWzWSZjCp6BK5pMQLcXsb/BIAtf8KN/y5j3cN+KQ5sdxlDMZv
	 aa01VTScHSbaNwob2PQcWWIUIOXkEBhn5RCoYefo4/L7w72Jhx+jQHpN5GVjwvDjHfa7Q
	 GsIFWRZaqsQ1x2/7UfWQ9ybpSaofcWj9edwzT18Y9gcTp9yoy9K08dhGe/8f9UxJ3v72a
	 82sSpDA7aQD1Hxe90vtiO1nh4XM/FDmykmNFP59i7g7zQhu4zLo0Y8AiwArLluszlWfuJ
	 EfwyuBBPxn0q4dRZw4B4hjQk5udPWGn+Sc36FrBKw6tC+DjSk2r1px7Z++wPemWgmKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=3NuRho+tkPbbmX5+8TRjS5PMcCEx5FC0mI9L7lhJczY=;
	b=Cke2B8SMzlUL7tKpQCalSO7L86yr6ISwVgnL1OmEQlbMIaZZBWXJJbpqTxammnlkc1Z1
	 McLBmyKEcwIaambr1ZbrirmHyYilWCq53o8EnhHpjelw8l6ezr5HcBXyyQzaun8HcTtLL
	 wrOgJI2bEChrVaIfzTBTUprJfCE/9uA6jm/F2dzt1Ofc5LWp7LIwTNz+WL0nkcNe1Y/zs
	 UTl9Aa2rmwkAsuo1Wt7kcW5zHMmlvdJfe9zv3QDUF1I5lwt6HIfWQ4/Amtgk9wEbzc5s7
	 6h+JVQuGYIX7SubozWxZbRWMWND750cbNBKX0vHDWWE4Z7U8mTyn4yzXnahmBKHHItw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbIGVKek;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68137606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68137606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KbIGVKek
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-93f2f2edb19so87825585a.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352951; x=1797957751; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NuRho+tkPbbmX5+8TRjS5PMcCEx5FC0mI9L7lhJczY=;
        b=KbIGVKekQQNK3qE36dyGUNBfwK7v6z9yK4VIkVGPW8fnEyqZuTUEcai/OpHRku7nYO
         7PSy9Rnix7sG7Ugfcf4DCnaQO5LJyTtlK4P2vz2ntEJ3/gQPMBMYNjmACC3P0JvQFTQV
         hO4//q7jyRJ6v04B1I4eMxH+9F+0M81odEnUGfQ3WAB6jCuomOroBsI1hcAguENoqkq6
         PindlcDA3Z8JcIff6l1X2YT0xzaPa6Nfvgo/wIgUAVfuWQbTX0LYbwejNrDc5rpIx0Gt
         b5IOqyp269xZpQEV5kYf4sGkADSt5hm9D8r6+XjBe0r5SA7yyuFpXti5913zOEzui6st
         ureQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352951; x=1797957751;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3NuRho+tkPbbmX5+8TRjS5PMcCEx5FC0mI9L7lhJczY=;
        b=PNM4mKieCfryi6vCpSaqMnaCP7D0w+kkXucKiP4RJ11p2rbzA7GHni3kI5qWkk1ujG
         rDrnI5jL71NYxMY4dt7VwYsSqF/Ynt298DC6uaCpnUuieOGrebqsaWcmpx44pH5m1RfY
         IA049PWLRdzWYrAfTZ6WtTkNvo2QQkg/fnx78cWa2e0qz0a1CbMWwoo1VyormIemhGmC
         Bw0YQkRqEW4YGlN85Di+OOGxJgfdRzrIPGmdPr7EWactAOfKnHsRaF9LJ7whIw8l2LH8
         2xdFRuy2m49FyXb7j//bnuNIjqqjVnq+GGK5R53q308OWlxSiYK4+DOmS+ManawqCOJy
         4ZKQ==
X-Gm-Message-State: AB4q+uFywFHc/xCmstmWgnmgAr4Zp1RSzRGkwjxl8rL1XPh5U+iJ9IA0
	Lx6N7dM7JpzenVObAoQvcXDFiZ1fM6+4IQyXl5vhOrB0WODMin/GJnB5VRSewtYAmg8=
X-Gm-Gg: AZFdTZcgSD33arsO6d6BjkjL56TLHDh7DguNYEncijlLB6GBAabnOZR9AHMw8j/Myj0
	QP7q1TxccfL//KN9svIaVvFX4CwSxha+9KLgefbSEF7yDrrTVKCGguQcHtXH/CLTihkka9grnm3
	eNrSjfgxkNUAYKW6qfXq5iwgwgrdQGbhkNKBpPR+/o64HDg0lcd7tuCvHea6OFhpbItV7A7YFnS
	nT8ieNEDjOs+yLzwIO0KCA6nATPHUSfSwAgV5k+OmTuhWw+ECDS9LYoLPfpboRefi89LNssASdb
	qljIXXU4MCH0bv45p4ScnYi/0PMjfTOBvD3Cun2mMNbr5F7NQ6V/5UhsxJ/+7MbzdzxgUoiCT9h
	N9RIdV3dGchR8Qty9//N9CSALMiB+h4AMaCHPBwEa1nGJHhb/K/ilOXTU7WGoOU6qZMoiZGY1Wn
	fJx4kqnQbOwgHQ71W+4XH9YnOSH2mbbJmExQXbtiOrmxPOjqIq7Ya22kH7re+K1aDm4cv0isvYZ
	8dc86mcRtTioXzXkOKCD1E09d9wLehqAXrq74IcsLp5WqMSqP1U3Zd6ykQF4GOtsCaGo00R65XN
	a27EUZL/yInLuQjg6Flp
X-Received: by 2002:a05:620a:6dca:b0:945:fcd7:7823 with SMTP id af79cd13be357-94caeac84cemr393045985a.63.1797352951201;
        Tue, 15 Dec 2026 08:42:31 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:42::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2efe5c9sm153824885a.23.2026.12.15.08.42.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:42:30 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Tue, 15 Dec 2026 08:41:42 -0800
Subject: [PATCH bpf-next 1/4] bpf: Add per-CPU data, fd_array and arena
 features to enum bpf_features
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-token_narrow-v1-1-be792d64622b@meta.com>
References: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
In-Reply-To: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352947; l=1647;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=DpC9Xtrln9x2vxNBvAhxtkOe94VzY0/tB1Q9Xdkx9ho=;
 b=eM+Bb3Ng2NSleZjlap0fPlNqm5kbYgS1qFuSpj3cq0AoDgIHlb0H+hvcevPxfw67CXCEY/f8T
 Bu9KRMxklb1CJQbF3xhlT7IZOxs5i9ZrmtOkmkcWTEg/Kb5S61rmJzi
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

libbpf probes these features with a SOCKET_FILTER program. If a BPF
token does not allow this program type, the probe fails, although the
kernel has the feature. Add the features to enum bpf_features, so that
libbpf can find them in the kernel BTF:

- BPF_FEAT_PERCPU_DATA: per-CPU global data, from commit 6e61f4f8b043
  ("bpf: Introduce global percpu data").
- BPF_FEAT_FD_ARRAY_CNT: the fd_array_cnt attribute, from commit
  4d3ae294f900 ("bpf: Add fd_array_cnt attribute for prog_load").
- BPF_FEAT_EXCL_MAP_FD_ARRAY_CNT: the verifier checks an exclusive map
  in fd_array against the final program digest, from commit 55f17779d649
  ("bpf: Check exclusive maps once the program digest is final").
- BPF_FEAT_LDIMM64_FULL_RANGE_OFF: no limit for direct value offsets
  into an arena map, from commit 12a1fe6e12db ("bpf/verifier: Do not
  limit maximum direct offset into arena map").

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 kernel/bpf/verifier.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 7ed3721194b23..8dad1c45e80ec 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -56,8 +56,12 @@ static const struct bpf_verifier_ops * const bpf_verifier_ops[] = {
 };
 
 enum bpf_features {
-	BPF_FEAT_RDONLY_CAST_TO_VOID = 0,
-	BPF_FEAT_STREAMS	     = 1,
+	BPF_FEAT_RDONLY_CAST_TO_VOID	= 0,
+	BPF_FEAT_STREAMS		= 1,
+	BPF_FEAT_PERCPU_DATA		= 2,
+	BPF_FEAT_FD_ARRAY_CNT		= 3,
+	BPF_FEAT_EXCL_MAP_FD_ARRAY_CNT	= 4,
+	BPF_FEAT_LDIMM64_FULL_RANGE_OFF	= 5,
 	__MAX_BPF_FEAT,
 };
 

-- 
2.53.1-Meta

