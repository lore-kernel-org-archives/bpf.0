Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099997;
	b=iqJzliQlNrccDOgQ+VoWttWD6R6ynmCYU03hIQ0h8CM5AfFvDyugknT5H8EQmtnz/+AP
	 jdkEeMvsCMVGsIKzNSAMzMxHh9vLLqhfoRfJQO6TvtFXKxL6hoJpJbMTuLbX6CNfh4jIi
	 23a1Rv4uO+q3YeH9RQa/dh1YqLX31KacyKdaomiZj8THL/f3wHFRrMNqBFnZP3FIjNC/U
	 hlT1Ckult4dk3PQOdmjtDtfvpvmeBybAL07RFmaGL4oT8+QPsmGKHnsLBDswX/Ij3mGPv
	 rFMGAiceRCoOn0Zvu6tDvnKlupmBoOZiu4EpkUH/jybvSOVY+9cRGA26yXHqJrTgrOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=E5tp62AL2oPWxTvPr6x+PmJTL9y5FG9zgMv5FAjLWe4=;
	b=Y5HUCMeOL/W3nZveSFw7lx2j9dP5bxEMntFFNGiTmwLMvb5n25q8B0vWSyNGP6MOr4U3
	 thx2FLcUgvlWT1YpUNXOUXLAL+VPgMwq4YI0gqaz49GD4maxdPBoSKd+s5Z7eyYs1NuFx
	 sCJxwA85h/rBSreXwS6KTat9F3kDrORBDtKMZZtq1BxBV/7143mU+A6PiddVBibEnASHE
	 Lt7LONlgikvE9sMl7OLlmJ35szsLbmQCdsEl+Mn3zGBzMnNlzG0MjuDIAllJITZ6CdN4f
	 zsyErXl020Nrz2LJEyoGpGiRNBpsWjOwU//lqGry8VJ9we+3SwwHy2VaMVZAnpllHtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSQZ2V0T;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10918606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10918606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NSQZ2V0T
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-4ad654ea104so2721146fac.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796099996; x=1796704796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5tp62AL2oPWxTvPr6x+PmJTL9y5FG9zgMv5FAjLWe4=;
        b=NSQZ2V0ThBNxpEadXU/NFA6gAE/RoiQAkmCmtNyJeSpi3UPYuQQuIBzY7W1tkho1X6
         iphGsK9ZEnoZJXkiYLECJQKDS0075FYocePiLosAnF/qcmIm3ykusuyImxrg59HW6PxO
         PltxzFp1MKFxsepz2F7x0c1+DaldgZqjKyEPb1jCk5xSnH8DiO9bHqEQaXDNdoqbOGPq
         BlbCkrMkEqX5RhkhbwG1kZmwK2qpFvP2TqS3hJWoipF657hMZ8BWjc+mOLuagEUJfoaa
         ERKeeH3LKMt4Bg/I2aXx4AxZKbbRLayYrBpCHXVfTdcSyq4luUa//uTeuXaaV7jfuQVh
         wrBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099996; x=1796704796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5tp62AL2oPWxTvPr6x+PmJTL9y5FG9zgMv5FAjLWe4=;
        b=bYTm2QhNN6L4ImVWEOWoAiipBi+6tjCmRsrKtzYOtAy64Z4LpdyTcMsWM7R/EqiPid
         RO2JVGWn4wvgP+NlBWF14E6ystLxs7tm7R9fSimV49lxYZCwnbIIAdWwXbUoZVj5zjjM
         zcvRcZyn7kmM06FamjwMueee/JbgPqlrdCIhH0Y9y5WpqBTVNQCFTWoL7SGotER0e+VC
         w2IGSeEqf1KIeuE8d9JSpEfbIsx2lgM2KI4mxUkv5B8GL19HC4T2UXYmgEJSVd4b/ImI
         vd6MZLfEPKMImIrGxNZEWS6y8tkFt8Ei7vGGyCKMgVUZzYYDLvXGdpi5RqcpDzcUC/Si
         5Cww==
X-Gm-Message-State: APuU4Z+/M4GHRjpvKqqubnDl/YiYR5tqT5YGiMIVM+/WVwc5iFFRvTwk
	50AiFbJNyIVjQr1V0G4Lw8rez5AKhUueIa/CKJnydvO66CTr5+p1ihGL9+pX6+Alw8o=
X-Gm-Gg: AZFdTZco8Tky1D1P4jpYhBV364bRyAvzQAEOX+96Lc9kfQFNBW8QNQJlZCPZzzpYaXD
	Xe1zPUXgOWgJ2QgDJA2DquGFTIj4/eXLqA5xa6qY03AxqzhotNCNnBYGR44lm5VdPKgWLLy23bf
	oS+VmE+FvQ7eFriSRU2DuJAtEBwQGi1oINKtws0FxVBYqGFTYVblh8d9RpNuFdvEOhiaYvuI12K
	7+XjlDjwRJ/JC9sIFoHkXX7rSTezzULDV67UWSspASMyFDx9s24ESaGI8nZj09AQB6qlQxxGAlN
	JdC1a0NeBYRCBUwA/UdBleHh3GPWqgprni3wkZg+yL574dDOqqlqnY0/DJKHFPmGsesuf5JyjBk
	Irrzxsb19WZ1WaCUAM/oWxG7BrZoLXvz8adt3R5bCSJ2wRMhFLghkSsWY/sjw3Hz8Ub5ZvjMvC0
	sk5l7DmOywqjkKsWpp8bnE1L2co9gODakfMY1xB2ADKy3kTLi+gKUvkYhyo3o4SMM2gd0HyCRAu
	wJB66fJ/KzckLVA0hxTL3xLlW4URm0Srq5f2rhUxNTsaPSgYH9YEMXz8+RMm2pm4YlRKrfs1lsF
	O2ncyzVsbrJ13rLL/ynIgC6jXHD2XuKD8yYGjJ0gT/LnHY0uRiBkWQDtB1bWiwyvNksBFxeFZyc
	D45JyWJZP7KN3GS+pKrypjJ9darIr1Mk/ZixXjl0Z8qD8r4ctEr56CSja
X-Received: by 2002:a05:6871:c923:b0:4a7:75e:fc7f with SMTP id 586e51a60fabf-4bc7beaf099mr31883242fac.7.1796099995907;
        Mon, 30 Nov 2026 20:39:55 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:8::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5b07d57csm30292358fac.1.2026.11.30.20.39.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:39:54 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 01/73] bpf: Refuse a program that is too large for bpf_prog->pages
Date: Tue,  1 Dec 2026 05:38:28 +0100
Message-ID: <07a8472de2d0c8f833302f12ad788c0b7bcf7b9a.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4700; h=from:subject:message-id; bh=7wyZz+kjQrdGo4S3cb+gaHDaTUn6lhbOyfPK2FTabm4=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb9amJy+S+kWSVk1dEVbB8WZ6LFtEasOp6mcp65fIJBQ4 lTl2lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCKF2owM/x4uT6wwtOO8s0YzO2eFRI 5NyOtJ02apsv5tU1t/gaPlE8P/sG35Ohu/PAq8cNAhxkHuVszadez2N41qLpVIXnQp4i9lAgA=
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently nothing limits the size that a program reaches when it is
rewritten. bpf_prog->pages is a u16, and bpf_prog_realloc() stores the
page count of the new size there without a check. Above 65535 pages the
count wraps. bpf_prog_lock_ro() then protects only that many pages, and
bpf_prog_clone_create() copies only that many, so constant blinding reads
past the end of its clone. With 4K pages the count wraps at about 33.5M
insns. No rewrite is known to add that many today.

Refuse a program that 'pages' cannot count. Every rewrite of the verifier
and constant blinding build the new image in bpf_patch_list_build(). Let
it return -E2BIG for an image of more than BPF_PROG_MAX_LEN insns, before
anything of that size is allocated. A rewrite of the verifier then fails
the load, with the reason in the log. Constant blinding treats it like
its other errors: the program is interpreted where that is possible, and
the load fails where it is not.

Let bpf_prog_alloc_no_stats() and bpf_prog_realloc(), the two functions
that set 'pages', return NULL for a size that it cannot count, so that no
other caller can make the count wrap.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 include/linux/filter.h |  4 ++++
 kernel/bpf/core.c      | 14 +++++++++++++-
 kernel/bpf/fixups.c    |  3 +++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/include/linux/filter.h b/include/linux/filter.h
index 06f128632d5c..5f038006ecbc 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1247,6 +1247,10 @@ static inline unsigned int bpf_prog_size(unsigned int proglen)
 		   offsetof(struct bpf_prog, insns[proglen]));
 }
 
+/* The most insns that a program has room for: bpf_prog->pages counts its pages in 16 bits */
+#define BPF_PROG_MAX_LEN \
+	((U16_MAX * PAGE_SIZE - offsetof(struct bpf_prog, insnsi)) / sizeof(struct bpf_insn))
+
 bool bpf_prog_has_arena_insns(const struct bpf_prog *prog);
 
 /*
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index facb0d6d2e8d..b1c8c246dc25 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -109,6 +109,9 @@ struct bpf_prog *bpf_prog_alloc_no_stats(unsigned int size, gfp_t gfp_extra_flag
 	struct bpf_prog *fp;
 
 	size = round_up(size, __PAGE_SIZE);
+	/* fp->pages cannot count more */
+	if (size / PAGE_SIZE > U16_MAX)
+		return NULL;
 	fp = __vmalloc(size, gfp_flags);
 	if (fp == NULL)
 		return NULL;
@@ -269,6 +272,9 @@ struct bpf_prog *bpf_prog_realloc(struct bpf_prog *fp_old, unsigned int size,
 	pages = size / PAGE_SIZE;
 	if (pages <= fp_old->pages)
 		return fp_old;
+	/* fp->pages cannot count more */
+	if (pages > U16_MAX)
+		return NULL;
 
 	fp = __vmalloc(size, gfp_flags);
 	if (fp) {
@@ -668,6 +674,8 @@ static int patch_image_relax(struct bpf_patch_image *img, u32 *tgt)
 	/* like kvmalloc(): the size of a prog fits into 32 bits */
 	if (map[cnt] > INT_MAX / sizeof(*insns))
 		return -ENOMEM;
+	if (map[cnt] > BPF_PROG_MAX_LEN)
+		return -E2BIG;
 	insns = kvrealloc(insns, array_size(map[cnt], sizeof(*insns)), BPF_VERIFIER_GFP);
 	if (!insns)
 		return -ENOMEM;
@@ -697,7 +705,9 @@ static int patch_image_relax(struct bpf_patch_image *img, u32 *tgt)
  * its patch, img->new_tgt[] to where jumps to it land, both map a removed insn
  * to the next one that stays. img->new_linfo[] is there when insns are
  * removed, see patch_image_map_linfo(). On -EFAULT, img->bad is the old insn
- * whose jump is wrong. No list has both removed and inserted insns.
+ * whose jump is wrong. On -E2BIG, the image would have more than
+ * BPF_PROG_MAX_LEN insns, and nothing of that size was allocated.
+ * No list has both removed and inserted insns.
  */
 int bpf_patch_list_build(const struct bpf_patch_list *pl, const struct bpf_prog *prog,
 			 struct bpf_patch_image *img)
@@ -725,6 +735,8 @@ int bpf_patch_list_build(const struct bpf_patch_list *pl, const struct bpf_prog
 		}
 	}
 	img->short_cnt = img->new_cnt = cnt + img->grow;
+	if (img->new_cnt > BPF_PROG_MAX_LEN)
+		return -E2BIG;
 
 	if (img->del && prog->aux->nr_linfo) {
 		err = patch_image_map_linfo(img, prog);
diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index a7116e2cb7d6..ad0ea7803332 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -533,6 +533,9 @@ int bpf_patch_list_commit(struct bpf_verifier_env *env)
 	if (verifier_bug_if(err == -EFAULT, env, "insn %u jumps out of the program",
 			    img.bad))
 		goto out;
+	if (err == -E2BIG)
+		verbose(env, "BPF program is too large after the rewrites: more than %lu insns\n",
+			BPF_PROG_MAX_LEN);
 	if (err)
 		goto out;
 
-- 
2.53.1-Meta

