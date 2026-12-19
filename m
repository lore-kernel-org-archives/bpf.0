Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663886;
	b=PggnFNtRzyeAy1OHyNyewLkbDY1WZMqDbmlLJvCL7GktNV+yviL9UbqsCaiLfKiLLyw1
	 wCmzzVWiVAls9igk+GrWNeSRaoO/IE+p2j+JuA6KrSI2UiFSwu01AevwxnPxP/Zlh1MGS
	 QlelDQtfszwJUJGq7f9bZ2q81bNaOn6f0YpilrhcMR9NIwb0SWUT/HnrUC8gU8j873dv9
	 8AV+BAXlVWzPm9fao41tLO/pYWvu1CAQSwecEMr1bB8errcL3pw2/fY35Tcd8QlXhyD8j
	 Q6SfINYCQ07BYG+sdyShL4G175tF0uHM+f5tn/DxkZHBRdRgCoE/+X6elhhD3CX8GeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=MXkNz3l+i/9BBGNfy/57NZB2UbuLs3j/7rcgChN+CBw=;
	b=Wk77N2TNK3OgTZx/z3YEtSgZMbrlv1Ue3UwzBt2JJ9tGVMOLnXuf6oErbnrN4ltXW+4f
	 Uryl7Xg/o34njcFRGUPc7OUwNrcJdPQa9Q7RwCaVuutGpbM48TtmWLR19QSmuXC3kqJsg
	 pdAhlCGmgSsEqAUFNNZt2ovnYB9G/EQbKDP7ekPKo5e6gL4iIViEQaCYJpY0QXa+8KIy8
	 kUCKIfbqq7+pI0rG0gjdCwvgQrQ4q2Qr4LHCAj8bokSQRAa5tDv/1SsQZJlzaFgyhOBex
	 l4lRoPvclUCjNFqg1HhxZlrtnW4quNt0MP7VorwXFiirCJ9RB6uCo6jBXOAJar7qTgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3N9b6FW;
	arc=none smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBBE606A32D
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 07:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBBE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q3N9b6FW
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db1ef651e3so1533332137.2
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 23:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797663885; x=1798268685; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MXkNz3l+i/9BBGNfy/57NZB2UbuLs3j/7rcgChN+CBw=;
        b=Q3N9b6FW7XvC+JjmJ6GVs1aCwKyH+iwTd7N73uSRP9Ekb2ST9HjAuv6IXo1tRcqh6z
         LTaKY3J2HPpSJhXfEYcDCU0Pmirv6tpUsyVCaaoCQJ5XtDMTelSMYmuP52bhmzRE0/ih
         4eqGJ1VKZD6cgsN7d6snAFWHtOqr9y/hzQlmL52TLkssEO2ggFtvIgLCWDP6dVjW6jGr
         bUIB/DpXIl3KaxVkYIs4+qFmvdYtUcWA9dJ/1a7a+CtCiXyNrV5KCggd44DHJkIkt+eH
         lohDM8evKGnU9/17vyJjuDG+NY1m28sjyttXZWIpkwFbXuM2OdaPc/LWPSKpPSInvI6W
         KzXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797663885; x=1798268685;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MXkNz3l+i/9BBGNfy/57NZB2UbuLs3j/7rcgChN+CBw=;
        b=2ps0+7NUosncxTq2x8dF/vdYa4qs00gcJM2qvddx9EKZvygPzGlGLye3BMfCSy/Vb3
         M00WXxzXSKSwbbtc92VG2MtZsvInc+izBQFAQ18up9DMuUsCftB7dwvFSLcuVTY7XXx6
         Be1yXnx31rLSomavgDco9mCKPI3NgGaWOwWmlWThShfTWmBL090unAvqIOHdl6q/SO2/
         N7RMy20kYz4W8Qhx/MVz9DBvnciKhLLY8rGO2E7dGmnHcd7dzwkaZHQwcdYvKRecPe/U
         9ruJNiT61XQrJRdouOrgsr/FLtWqHD255FOdvp3bk8pp7Hfj03bpvFfkusqgv98IhCsF
         cDkA==
X-Forwarded-Encrypted: i=1; AL+hErEfUdX45J+6w7Y3yavbJzSFhzzHlt3W9hPdAOhjG/U5rraPIiTfBj1Q6vVrlHji/nb2+IM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTtLXONOmpR/oJM7vni+1ct6jfOMGGUVFHodCCPirOKnHn2XT5
	0sKDTLQK94bUmuwRVCHGmXMJGpYim+ZILpMxlDQbx/M1ac9J8PogowCltacoeQ==
X-Gm-Gg: AZFdTZdMHM1F1CwJRIwy9r5KMeakF7hNG1FdvOp3gSwBYRI/USLit2DwqFY61Xis3Jh
	CAuwzQRrTtaXTTo23SS75+v9Fm4zi1edHPcmxUHVpnldTeUtsm9shwUJ+TmOfHYB4HWwFPXwOSv
	9vsJatKwqLgfiL93If6pqYQlxraU/Tk8rdiRiBpkPn9KlzSMeWejWievP2bEOmv5R57tuPofOrH
	83YC22WeVwh97WvKAHf2gWu+Y6vq74HaBdqf7wvOYVOK8dPm3vkYf4+XVCj+1dmm1AwMF3vmXxy
	RgY8fLryhY+lxK8kx+/zeOvigPYc7XW6LxOBNQTTNTE4XEKJ4IEvgxbk5XfrURzpIm5zRRgYvdU
	nYkwWhHvWG6EsiAxJIMw15j6XusrJCO9RdwNEOYadgkIAxcii7VKvcvAs1d2aDmAqo9DJ3SPSqc
	gOCIStLPvMUMfcBFOgy7amEWemQv5WKqGc601hlbGMiDF9QDCJsCILAzaNLprC3g5eyU8wX+arp
	ntvfvfOaB3t4T7D4A/9toXfObSZUqKGC5tc9wd6F1mUf01wZxBgM9PU6LYNNJAbYilRyJ2qZKAB
	j/i/wtZog2pa9D8qBFLV1+re7BKc50EJ8cVi3XRyej7t75irTdwLwSEr3X1a7SNJKrjzcp1QNU0
	9qHOmHgVNM6tPPPUlpqdWO3q877SIvn5lJNABwiXM091qPKMC45nqolo=
X-Received: by 2002:a67:e704:0:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7dd903c269fmr302647137.3.1797663884991;
        Fri, 18 Dec 2026 23:04:44 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm351853137.1.2026.12.18.23.04.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:04:44 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 23:04:40 -0800
Message-Id: <DNOINTOR7OFL.20YUBDBIQVBSE@gmail.com>
Subject: Re: [PATCH bpf-next v3 1/2] bpf: Add kfunc to read user
 floating-point registers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Derek Parker" <deparker@redhat.com>, <bpf@vger.kernel.org>
Cc: <daniel@iogearbox.net>, <andrii@kernel.org>, <eddyz87@gmail.com>,
 <memxor@gmail.com>, <song@kernel.org>, <jolsa@kernel.org>,
 <oleg@redhat.com>
In-Reply-To: <20261215160747.3000160-2-deparker@redhat.com>
References: <20261215160747.3000160-1-deparker@redhat.com> <20261215160747.3000160-2-deparker@redhat.com>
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

On Tue, Dec 15, 2026 at 08:07 AM Derek Parker <deparker@redhat.com> wrote:
> +	/* As ptrace does, give the getter an aligned buffer */
> +	ret = regset_get_alloc(current, regset, dst__sz, &buf);
> +	if (ret > 0)
> +		memcpy(dst__uninit, buf, ret);
> +	kvfree(buf);

That's kvzalloc + memcpy + kvfree per call on every arch
because of one u32 store in riscv_fpr_get():

  membuf_store(&to, fstate->fcsr);

riscv handles a misaligned store in hw, in firmware or in the kernel.
mips and sparc use membuf_store() too, but their JITs can't call kfuncs.
The other getters use memcpy and memset. They don't need the alignment.

Pls ignore sashiko on this one and go back to regset_get().
This is on top of your patch.

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 5ed4e9b..e4bdda1 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -3470,14 +3470,12 @@ __bpf_kfunc __u64 *bpf_session_cookie(void *ctx)
  * uprobe can use this to read floating-point arguments and return values.
  *
  * Return: the number of bytes copied, -EPERM in a bpf_wq or bpf_task_work
- * callback, -EOPNOTSUPP if the architecture has no FP register set, -ENOMEM,
+ * callback, -EOPNOTSUPP if the architecture has no FP register set,
  * or another negative error from the architecture's register set getter.
  */
 __bpf_kfunc int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz)
 {
 	const struct user_regset *regset;
-	void *buf;
-	int ret;
 
 	/* bpf_wq and bpf_task_work callbacks don't run in a uprobe */
 	if (bpf_in_async_cb())
@@ -3487,12 +3485,7 @@ __bpf_kfunc int bpf_get_user_fpregs(void *dst__uninit, u32 dst__sz)
 	if (!regset)
 		return -EOPNOTSUPP;
 
-	/* As ptrace does, give the getter an aligned buffer */
-	ret = regset_get_alloc(current, regset, dst__sz, &buf);
-	if (ret > 0)
-		memcpy(dst__uninit, buf, ret);
-	kvfree(buf);
-	return ret;
+	return regset_get(current, regset, dst__sz, dst__uninit);
 }
 
 __bpf_kfunc_end_defs();

pw-bot: cr
