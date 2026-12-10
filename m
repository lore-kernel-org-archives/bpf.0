Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871068;
	b=2C5okfDT+emrdtaizR87Uxe9TfPdGQEBuyxZJOvQCmePO/aWLYvOjrK78NkQjaCtROpB
	 ET1pa/m/dVXtcvR9GiLwdCXTGNdl9tTrCvppg5/9b6TDbEdsUlOQy/1LR93ebiYPqedzd
	 iI7KPk8FMO7Oen0wzgevMB80mFGVDtO7S1+5o3YX1M0ROJknXyFzM3FPQVaicniU0dAz9
	 IaxsP/LRpWhlzbKON4Fv9AJQJzIsdqBpfwuhdrCur1bldRJPqeI47myrgaGL3G7MpF+BV
	 zesL5MJsHUgJIDwWl+1gVLIxhqbCh/ubuoeeZZV5h1fNyPNKTDQDdwZPMYewNf2b/LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871068;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=t2zuU4hW8RCqPT/8R4PHnkPscDLieLqc+gq5uHy8Q08=;
	b=McyFArVlZPKXwcetbE+CBACjjNb3uwYm3cE97rFxm95hNZ1UDAKaioC5rfgitoiFeXBH
	 zzw1Q+lwX2S1p17mXwux3rzPGvfcp+1La6O7Mljr83/myir6qmhIt4BpoTss5P9GLhtW+
	 UtVCcpxqyzVntBoX8+gIwCGd5FRGDVvC44PISzz+qJr62HgDXmvqjTFTKWTOa/2iMIr/L
	 uTg/L0l8sSBjFZ4jl/huNDQUCFnSehXsaOfBah93SirqA8mjZKPl5Yq2FtjVcIJbSdkWi
	 Z0O/+B5ifD1U/N9AOmnkW9mpuuRQLjIy1K2uv4/+FYkzbbbPyZbSH5T54/a1pEGv63Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqoDUQfn;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3721F606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3721F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqoDUQfn
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso759483a12.0
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 18:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796871067; x=1797475867; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t2zuU4hW8RCqPT/8R4PHnkPscDLieLqc+gq5uHy8Q08=;
        b=VqoDUQfniYbRfRhnJHuD+oIYbTOmgRJKJ3/hMZUeokaelHpbV90NSHMIX+/asx6sGT
         0kvjdFy41usmdGWmYcgJZVpMh/El261E0N/iigO6E3tYSyhiZowpWo1wJSVT0jUCn/MR
         VVFArtN5vXERiQDccXZcTMoviOr25XKrrBZwXmrAawoyVPGQu8N4UV4Cp8sNoaThdZhC
         pBFNr09pN0+WkWZ5LEu3djT535QKoHQ/AraDrvxSXmQMccpVYfkfKT2MU8+FLCGHT/46
         tyKsARafE9MnVTf+N2ug9wn7F5UzA4pAeKcvKuyXC40pMHkV9584Sb4ebRz8NdcyQibv
         f84Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796871067; x=1797475867;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t2zuU4hW8RCqPT/8R4PHnkPscDLieLqc+gq5uHy8Q08=;
        b=FJObj+tMQwXDSIttg/t5dr0qYn4eI5FEBXlb9r8x64rNsimLc3PjSKVUQGuuFW6xVh
         3i0AMtkG75yuFNC+9FuV39I9n6VGUNAC9Syem32+FnQRtdT3eW4KwD9abe0Jf6t8aE+u
         rTX2iFiORxnvEWN3+zObj1F1C8fpnvXxevWpa59s7EyFLJQInRtA3MoWS0IzTZ+qheJy
         /5D2Yfiq+flIRhLbjU8I9KMJqhda6sboT9UCZOWRAlq+4BoQeFOU72gLECqpLaJD5WQk
         fGGUxdHLLvZr+OmTZtFOSuRq1jW8wv7EtcShKYZ5hFew9mAkLVuQ62Ebqqn9UOdwIZJJ
         62GQ==
X-Forwarded-Encrypted: i=1; AL+hErGDgUUBDG71NZBjo6tTqbj0l8t8YB3sCZeOlDK0bBvQuKRJgr8dM4akwBNR9S/XzgujwNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnYXgzCHQlnOKtz7Ai0KI5sG3fGtuGF+SL9ech+5J2P+5eaiR9
	9RR03PZP2iOV1eoYffqC9L7cS9PxC87TQdAajg33l0m4rqlXJxpuJesJ
X-Gm-Gg: AZFdTZeZijg3rvwqhcBRTBeF9DfaW+oWu1Bot0warSl8aOi2qHgMsZqLas+mGqzWwi/
	3WGMZZaI1lfR+U3vmN9Y5cOeYg0lyu8GyvLywPC7a/hOaOb99rhockfu7DL0Ah3VNcox++6Qgd9
	4e/zC+taDgLgHALHfAw4XoEJVmcPG5qeF2yAL6yZJz0auSg0omQAR56XMBzr5rh6z2IgQGjHp4C
	HO8EhB0xMRcVbFONIick54/R4awGHjBPzTkA+tSjn2qFLUzefxnDqyTQl2IC8N9fTL7CI0w4BMV
	a8I679oGLMebHvRyXuNx+ymNC8KdsN0U7RcxEIfUe2FzJ1viK5velgGV9i6bjd3UC9IViFZbJCU
	30V1WsTPnW8mGtRstn0/39fYqvH0mF1e8O3TnRQSbj1Lb1EqkCOztUPb138o5PqOSPDI1veXz8k
	0RiOSAuNoRmUZIrnaqxWzyoEfoPjODLg4taS7XLi1cW8jOIOhdSYAMcZOja1/8obM9TgAWCzy3t
	9qNlFSm/ufrOrjPlXlP7xi160aX3vC1KVZlw2RLVs5sTgGXqf9CNUna1bmtp5RROr274+8wpzYu
	a3Z1eDvpFD6QF/irepya6zvDUIpt4PmMbqlH/6ouS/E6Tom7gIXUmL9kHRYNQiV6pPD7B4Z759y
	g+wyuQzg/v6srUZrrttE7trHhHqbUfMaK28x9YdhAAlZdpJ2wfBk3IMkK
X-Received: by 2002:a17:90b:3ec4:b0:3b1:bf11:c65 with SMTP id 98e67ed59e1d1-3b86f39c5fdmr5490506a91.1.1796871067192;
        Wed, 09 Dec 2026 18:51:07 -0800 (PST)
Received: from localhost ([153.61.198.242])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a065e003sm1036741a91.16.2026.12.09.18.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:51:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 02:51:06 +0000
Message-Id: <DNGPMS4F3QLV.2HFM7B6FVHI6P@gmail.com>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <song@kernel.org>, <jolsa@kernel.org>,
 <oleg@redhat.com>
Subject: Re: [RFC PATCH bpf-next 1/2] bpf: Add kfunc to read user
 floating-point registers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Derek Parker" <deparker@redhat.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261209182601.2492487-2-deparker@redhat.com>
References: <20261209182601.2492487-1-deparker@redhat.com> <20261209182601.2492487-2-deparker@redhat.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 10:26 AM Derek Parker <deparker@redhat.com> wrote:
> Uprobes and kprobes both load as KPROBE programs, so check the program's
> context instead: a uprobe gets task_pt_regs(current), the registers
> saved on entry from user space, and a kernel probe gets some other
> frame and -EOPNOTSUPP. user_mode() isn't enough, as riscv's kprobe.multi
> builds partial registers with a zero status field. The verifier only
> accepts the unmodified context pointer, so a program can't fake it.

new kfunc doesn't need a special case in the verifier.
Make it kf_sleepable.
and drop RFC tag.

+/*
+ * Copy up to dst__sz bytes of the NT_PRFPREG regset of the current task.
+ * Return the number of bytes or a negative error.
+ */
+__bpf_kfunc int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz)
+{
+	const struct user_regset *regset;
+
+	memset(dst__uninit, 0, dst__sz);
+
+	/* bpf_wq and bpf_task_work callbacks don't run in a uprobe */
+	if (bpf_in_async_cb())
+		return -EPERM;
+
+	regset = find_regset(task_user_regset_view(current), NT_PRFPREG);
+	if (!regset)
+		return -EOPNOTSUPP;
+
+	return regset_get(current, regset, dst__sz, dst__uninit);
+}
...
+BTF_ID_FLAGS(func, bpf_get_user_fpregs, KF_SLEEPABLE | KF_PERFMON)

pw-bot: cr
