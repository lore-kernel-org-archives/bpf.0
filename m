Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605942;
	b=FL0VAGPcqzOdeHoVppU6ZtD0zNO4j9PPxYdnq1pQohNz1KIDQrUwadQMeGcl1IK8vl7w
	 OEUYZuQztDZSJftlHbOkkPN2qqcOqaJhXU/7IH0dNosAq4TW6notZ2w+LpNYVQD8wolwh
	 0H2eLEiWCl1wIauHstamhEMdK6ZR8tUPXh6+1s8JJ4iXTWla/wCZ3wJ4OKRtRs+y2fy7e
	 1PxqNMrRnfl7bV/4TO3APfMpj1N6blCJIL63b23XFoZ8tLPXshoJRM0TgC/ze2IqVCq/Z
	 KuRadlA6vicCqUI7RFmPrO+Xk5PDjXZcwO56rgoBmvdI/1oCuCmnEC3gR+7DTytrKAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605942;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:From:To:
	 Subject:X-Mailer:References:In-Reply-To:X-Last-TLS-Session-Version;
	bh=0AfYa1rtAf9V7rRmpK1qbwIjRXlrsedaBlTnUk1kG4g=;
	b=3nyi/G515vr3j5mUOQZHxkEFXEsiCfd92jLCTPaEbFI4l6C+azWJ+3lR1lorp7zZemL6
	 sISf+QyjVxj03VLn2XIKGR7jknOlc5cJgpoua5m+jR3jAVOShSfLdI6i7QuDV4gmnO7tp
	 Ej2Jntc1zTdslUpqgsxeEjF6ybuH927E9mn9/D6/jEfg5dYeQChdyrAQiJmMLsqmHnMwV
	 ic5hvNIK0YeXi7jRJxUHEX67tZheMuybSoU00PWfetMNCcE6997NhBMs+3mX2Eg8MyTyS
	 sqmME/tmqWSCZJr19EwtEGseCOC8mYRKUpE944tM4yagAHC6IXZ6BH4u2PWdNKNTJ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=21U3GSNt;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2A9606A32D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 14:59:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F2A9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=21U3GSNt
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id DBF9F4E41A24;
	Fri, 18 Dec 2026 14:58:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE73D6044E;
	Fri, 18 Dec 2026 14:58:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1B19C103C1014;
	Fri, 18 Dec 2026 15:58:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797605934; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=0AfYa1rtAf9V7rRmpK1qbwIjRXlrsedaBlTnUk1kG4g=;
	b=21U3GSNt4nmYJWxwmo+avOR6K4to9LpbwqEtpPpp8fO0ygX6XiPWgy/T+AEGa9qv5lgRCJ
	TY7CV7OHFXTOJAzPgR8JGxQxxE+7knAWEw6wYW7lV5XDqKmVKgRgkdmeakO6nCAmfNajGO
	zNoHQVOSRBpCnUCaNjNUTQuNrjOEI3z4rFlT+9RYOlaNPed9tqDh154MAOhyo+p86T+uGa
	TGR9MSdPaPi6Zlz38hofvX6Lw9ID/MyofzhwrN6OKJdM2J58B5ElwmyWaqHGYwgwDt+PN+
	aRmh3zeo69kOr+5tfikDHLsup0YnmKND2jw0DURQCqT79hUhIZfxASaEOiKXmQ==
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 15:58:48 +0100
Message-Id: <DNNY4B0YR9VL.2BQ0O9AHFUYI3@bootlin.com>
Cc: <ebpf@linuxfoundation.org>, <bastien.curutchet@bootlin.com>,
 <thomas.petazzoni@bootlin.com>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <martin.lau@kernel.org>, <mason@kernel.org>
From: =?utf-8?q?Alexis_Lothor=C3=A9?= <alexis.lothore@bootlin.com>
To: <bot+bpf-ci@kernel.org>, <alexis.lothore@bootlin.com>, <ast@kernel.org>,
 <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <martin.lau@linux.dev>, <song@kernel.org>,
 <yonghong.song@linux.dev>, <jolsa@kernel.org>, <emil@etsalapatis.com>,
 <ihor.solodrai@linux.dev>, <rongtao@cestc.cn>, <danieltimlee@gmail.com>
Subject: Re: [PATCH bpf-next 5/8] samples/bpf: drop the tracex4 sample
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261217-drop_kprobe_samples-v1-5-561ac9b1a3b9@bootlin.com>
 <de1cf6e8f3346f13362d7d958d24a96f4868ebe5ec4dc4f843d2ff2c74fa7d37@mail.kernel.org>
In-Reply-To: <de1cf6e8f3346f13362d7d958d24a96f4868ebe5ec4dc4f843d2ff2c74fa7d37@mail.kernel.org>
X-Last-TLS-Session-Version: TLSv1.3

On Thu Dec 17, 2026 at 4:43 PM CET, bot+bpf-ci wrote:
>> samples/bpf: drop the tracex4 sample
>
> TL;DR: Commit message only: dropping tracex4 removes the last in-tree use=
r of
> BPF_KRETPROBE_READ_RET_IP, so the claim that selftests cover it looks wro=
ng;
> the hashmap key description is also inaccurate.
>
>> samples/bpf: drop the tracex4 sample
>>
>> The tracex4 sample hooks bpf programs on allocation/free functions and
>> collect statistics in a hashmap keyed by the calling function IP. The
>> data is collected periodically by the userspace part.
>> The bpf selftests already cover the bpf features used in this sample:
>> - kprobe/kretprobe programs are used as a base for plenty of selftests,
>>   either for kprobes testing or for other features
>> - hashmap maps are used in plenty of selftests
>> Drop the sample.
>> Signed-off-by: Alexis Lothor=C3=A9 (eBPF Foundation) <alexis.lothore@boo=
tlin.com>
>
> The commit message says the selftests already cover the bpf features used=
 by
> the sample, and lists only kprobe/kretprobe programs and hash maps.  The
> removed bpf_prog2() in samples/bpf/tracex4.bpf.c also used the libbpf mac=
ro
> BPF_KRETPROBE_READ_RET_IP():
>
> -	/* get ip address of kmem_cache_alloc_node_noprof() caller */
> -	BPF_KRETPROBE_READ_RET_IP(ip, ctx);
>
> Before this patch, this was the only in-tree user of BPF_KRETPROBE_READ_R=
ET_IP
> or BPF_KPROBE_READ_RET_IP.  After it, and at the end of this series, the =
only
> matches are the definitions in tools/lib/bpf/bpf_tracing.h.
>
> So nothing in-tree expands the per-architecture variants of these macros
> (the ctx->link variant on powerpc, PT_REGS_RET(ctx) on arm64/sparc, and t=
he
> bpf_probe_read_kernel() with PT_REGS_FP(ctx) variant elsewhere).  Doesn't
> that contradict the statement that the selftests already cover everything=
 the
> sample used?
>
> Should the commit message mention that BPF_KRETPROBE_READ_RET_IP loses it=
s
> last in-tree user, or should a small selftest cover it before the sample =
is
> dropped?

Indeed, there isn't any internal usage anymore. I guess I can add a
small test exercizing the helper.

> Also, the message says the statistics are collected "in a hashmap keyed b=
y
> the calling function IP".  In the code, my_map is keyed by the object
> address (PT_REGS_RC(ctx) in the kretprobe, PT_REGS_PARM2(ctx) in the
> kmem_cache_free kprobe), and the caller IP is stored in the value
> (struct pair { u64 val; u64 ip; }).  Could the description be made more
> precise?

True, will be fixed.

Alexis

>
>
> ---
> AI reviewed your patch. Please fix the bug or email reply why it's not a =
bug.
> See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/READM=
E.md
>
> CI run summary: https://github.com/kernel-patches/bpf/actions/runs/500894=
06649





--=20
Alexis Lothor=C3=A9, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

