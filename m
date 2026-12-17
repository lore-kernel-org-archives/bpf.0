Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528428;
	b=JjURK6l8jBnjie0NsW5z5Jjrm2PHzdQoZ6982iQ0ISfCl0cNtcJGnzLiTO1fBqdq+hDh
	 fMwbaV7ffElkHFHCLnIhOAmfVLAIZydzynfA4VT0ezJ3myL0+AbY1ERDsEd83TGyo0ODI
	 vG5zS2HRYDpP3m9DbAPQsTwA2S9MAJ0e7TMDsy9ULS9G6KW2otqXH3fD+7Jgts766noFP
	 TG6Yk9t6OCfQ6fA0n/3RpHX/+Bke/vdUR0xrful7drlaFTWyFZRGaJshL1Tc5QylieHxf
	 uAd85oswBHJzimUoURqVaGXnYWd3KL38E3o4C60k46JXhsuqcx5fzLMcLB+jNCbzQNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=h3huxi+blyDZTUAek08Yp06Dvl6fplLy8/abTX5ir5Y=;
	b=uV8J2orZYS7i4kn54dl1xrnCLZ0tGk8VfKVgmbRiwboOtxGsehgUJgwxE9NNpmuq+DF7
	 yyibKsKwHcjvDtTfroYPPqxCcT5llsobH5nmYIqeXLhku5TDMt9TVr8FJJyFz7VPYAj9b
	 Sr517DyrLSEYC+reLVfwPoCG/12CwHO+EloMLtl7L12lMnXPxCOhELjQdWCt/6M+LJ5NJ
	 T3OhKS0gzyQqjgz+QMy7kDEX212NXFxhBrL1qEwUB3UpGSHSTZhekoINYjBc/f4q8d+4f
	 3kXqGRAaPJsWdsjgNlPGc2ifCPOvKA0vxDyjgYMwGorhtmGry5QwPedaOgsQzVHWwZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSuj7wG7;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE109606A32F
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:27:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE109606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fSuj7wG7
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55fc7e8596fso11988021cf.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528427; x=1798133227; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h3huxi+blyDZTUAek08Yp06Dvl6fplLy8/abTX5ir5Y=;
        b=fSuj7wG7oBzrb4PG6YExZht5mGWh05EW5Jd/2/voH4aqpTWMCg2USxOJXpmzetHBUp
         J/AgZTxfpabl7xzYnr5GPh5n+iNXgBPZSRcWbHdrUQRF5dtMHk2TWkGZO077XVynIxda
         MXS/JZsqq4IqidK4xYQXpDaGybAdz51U4EVgsk+p2aDjM5lXZUX3llabNZhBXBb7o/B2
         pbqp9vAs/y3m+yYTCBvuWb5ghfnf0Vo3Ugcer/utr+BRpeinzeibdtWKYT/6+d3H9s3N
         WiT43d5VeH0Uus+NhSCIHpLtA0ySQRwvUguKLeKtwAFSBneVNmtyfoEr8fg7ACI+TETB
         c8Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528427; x=1798133227;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h3huxi+blyDZTUAek08Yp06Dvl6fplLy8/abTX5ir5Y=;
        b=isVPOUOs141vc1ZHyaO3CjMwgZ81q+YVu1nYWmaqh8aGluOLEF8h3tpMSxsaBl5CiO
         qSlF2SIWMGk1B3FEXKdVTDb3r3vr3eHvEV38hgQL6aDN7LH/7N4zdi7ht9OBDPgOmbea
         LaKXqs+j68v4p5In23ARRVF5Nj+rwhy7UHksCc3QgKaUbKB2jO6OUtC8YGrHQTH30MHd
         f31EGtxzNVw8bmiLkDor/ek2fTfVk0pjTTOxkqnNTPJ0d+lAlj5xC/maruj3crWszQLU
         MBzHhdwqA4apnThAZRqbr1cfpmWfx/YOFZFpmrGOUEYFGhHvBagCaHMcBS7ZrG9/YFQP
         8t7g==
X-Forwarded-Encrypted: i=1; AL+hErFxz6nmcC+mYoxWj8ILuqFUrI/UUOQhErL1fPuJvRglpc03Scn2bmgbKfyTaGzePIv2UNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+U4wBqcVCKdjU2q0d7FN5MC6t9WgFZDCyafKGzsUwCMVuV0vI
	zbTTHHI37eIN3H7/SePJ8z6wdCBDsc/kDtx7HKfdJktiPAB7Eo2ApFhSC1lslpGN340=
X-Gm-Gg: AZFdTZcGhxCpEt30odcGee84z0tuMZqPdbx7V6aD+Wvf29qPi1+F5nIcaxEBc+S9ZJq
	QMiJLIrJmLLmBK57x+GEwEiNrF1skU4ffCm47C53vQOjiqjeFaBybArDZI/fuNeg2Ogeb8D0RtC
	1R8Z4+Kx8F02f3BGA0MAyuFrKD0akY4tWKy1I6VvgZxpy8+YUqHsk4P5mag+U5t3m8I78Fgbgco
	YIBL8XO18CNvrxvjDMPl9fDcUSiQ0nKamXAeVDokAjz06oY6DIV1ZxD+bd3F4x8lVN9Nm0UgCNz
	j7wDGbieCdd8EA9HzgOGoZQRov2bYwWfmPJXpK+D8grq2hKw/QOl4JTNOAPB88Ud+wxe9F8ejVX
	JWIjie7xkc6flkTyUwcG0aha5mrOb6Io7l/j7UegXpBa4dOHAWvnysYRdo96pyMAX7mw+PqMugs
	lB1DhopfG5l7trWbbm4QKtYU4Xwr5af2y6uvEyhaKwaGlfKjmZhYCUKlQx7WLl7tMbfiOiumRvd
	PxjYWfrry2RGKjEvp2Ab7wNe9844G/W5ytNXSm7B/vlreqGsnjYnx5kly0JqzGNiZDJOhIlwW6o
	tS2+4aT5SHSH09aGadIDsc9RG257aU4+oKINU7RCmxs=
X-Received: by 2002:a05:622a:5597:b0:560:261f:404c with SMTP id d75a77b69052e-56050b2ce9emr44091021cf.54.1797528426404;
        Thu, 17 Dec 2026 09:27:06 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:44::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603df20f01sm49390301cf.0.2026.12.17.09.27.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:27:06 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Date: Thu, 17 Dec 2026 09:26:45 -0800
Subject: [PATCH bpf-next v2 2/6] selftests/bpf: Test sk storage maps that
 share cache slots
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
Message-Id: <20261217-sk_storage_prefetch-v2-2-20d342ea2f4f@meta.com>
References: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
In-Reply-To: <20261217-sk_storage_prefetch-v2-0-20d342ea2f4f@meta.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Andrii Nakryiko <andrii@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Jakub Kicinski <kuba@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, daniel@iogearbox.net, 
 kernel-team@meta.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>, bpf@vger.kernel.org, 
 netdev@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797528419; l=2476;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=YqhlpfvTiwdgldp4QYJy5w21CcI9Z43UAEFE9FQ0M/8=;
 b=LX8a/mMBpe5yuDSl4habygGkHBOl2z+SNoNZmIfL7ZcB+EOq1lFbWReC4rVvr96uz6BrT/3jk
 4Smughu3p+BAKnDJfjo9EW9lBqNXSpRF3nuQxLzPUtCaHSx+h67UxwG
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

From: Mykyta Yatsenko <yatsenko@meta.com>

A NULL cache[] slot now means that the storage has no element for the
slot, so a delete must refill the slot from the other elements. Use more
maps than slots, and check the other lookups after each delete.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
 .../bpf/prog_tests/sk_storage_shared_slots.c       | 57 ++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/sk_storage_shared_slots.c b/tools/testing/selftests/bpf/prog_tests/sk_storage_shared_slots.c
new file mode 100644
index 0000000000000..d75b0f6115f5d
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/sk_storage_shared_slots.c
@@ -0,0 +1,57 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <test_progs.h>
+#include <bpf/btf.h>
+
+/* More maps than the 16 cache[] slots, so that maps share slots */
+#define NR_MAPS 20
+
+void test_sk_storage_shared_slots(void)
+{
+	LIBBPF_OPTS(bpf_map_create_opts, opts, .map_flags = BPF_F_NO_PREALLOC,
+		    .btf_key_type_id = 1, .btf_value_type_id = 1);
+	int fds[NR_MAPS], sk = -1, n = 0, i, j, val;
+	struct btf *btf;
+
+	/* sk storage maps need BTF for the key and the value: type 1 is int */
+	btf = btf__new_empty();
+	if (!ASSERT_OK_PTR(btf, "btf__new_empty"))
+		return;
+	btf__add_int(btf, "int", 4, BTF_INT_SIGNED);
+	if (!ASSERT_OK(btf__load_into_kernel(btf), "btf__load_into_kernel"))
+		goto out;
+	opts.btf_fd = btf__fd(btf);
+	for (n = 0; n < NR_MAPS; n++) {
+		fds[n] = bpf_map_create(BPF_MAP_TYPE_SK_STORAGE, NULL, 4, 4, 0,
+					&opts);
+		if (!ASSERT_OK_FD(fds[n], "bpf_map_create"))
+			goto out;
+	}
+	sk = socket(AF_INET6, SOCK_STREAM, 0);
+	if (!ASSERT_OK_FD(sk, "socket"))
+		goto out;
+	for (i = 0; i < NR_MAPS; i++)
+		ASSERT_OK(bpf_map_update_elem(fds[i], &sk, &i, BPF_NOEXIST),
+			  "update");
+
+	/*
+	 * A link puts its element in the slot, so the last maps hold the shared
+	 * slots. Delete these maps first: each delete must refill the slot.
+	 */
+	for (i = NR_MAPS - 1; i >= 0; i--) {
+		ASSERT_OK(bpf_map_delete_elem(fds[i], &sk), "delete");
+		ASSERT_EQ(bpf_map_lookup_elem(fds[i], &sk, &val), -ENOENT,
+			  "lookup deleted");
+		for (j = 0; j < i; j++) {
+			val = -1;
+			ASSERT_OK(bpf_map_lookup_elem(fds[j], &sk, &val),
+				  "lookup");
+			ASSERT_EQ(val, j, "value");
+		}
+	}
+out:
+	if (sk >= 0)
+		close(sk);
+	while (n--)
+		close(fds[n]);
+	btf__free(btf);
+}

-- 
2.53.1-Meta

