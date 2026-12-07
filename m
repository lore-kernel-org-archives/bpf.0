Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796671706;
	b=GS3zq/iQ00HBQWEdpFkcuppFhIy34JslRU29dxfBVNPO6Wz33dC+oAWHUXRQrQND+5C5
	 reLM8nCiPQxk3iOlwTEx49Wbs82O1GmYSRZP/+UKREGOacbklv7phNJ3uWLm+GGEmVZVi
	 xo6LckkszFQi4/6NDL/4DtUcXABhvFwL+k0cKO29FwBK6fR5GNNycMO//x8M1y7eD1Ohn
	 dWGHoRBwQlTCWpc5C6gxdLmfHvIRcdTJWFlr/hUUF6gSc78VDw9usCCLngtV4UZCXpcgS
	 hFJURgL5SnL1+ZXnhj8yov2BstBgb0IVL1aXR7OF9kadgOh4MeOhhmojpOupAoakuZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=hlZc5tvk8ItobfOL6tS2UdyMmIFDFuAunr5cSfuRgmNQDpLA306mkPDbOwqXrWDlOmqi
	 16+WTNM2q/DfkKwyRdjaWa7UBpOfqdyKZvq6YSA8pMlyHhAB47cNxfnV7LlN5ZcEIgLXs
	 WK8kFm39ZGMc63sGC/4CMCUApgfclk+mgN6QPxEg8fi3KtPdPKd4kJ/m8Irx5feRwVlF1
	 q8Qieoa0vjNKfIYphwczL612/lf1f9tRK74cOW1sP/WnxjUVO4XSOc9jye8EUkdm+mlEt
	 1fk+BA+fNGjYCr+EgOaCSVvxq2GiyBEgztTD7u95saJuf1fPGLnWN9h+ShbBm85kG/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="m5vdB/BS";
	arc=fail smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50DD7606A334
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50DD7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5vdB/BS
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-54492d8a988so40461cf.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=Q+QbyLsYgHQy71aEo8zobOIqG/PHNYbhuhgCwkxS/ghwHMv0ULcaIDx1jl29VmA2oO
         tTu/Pgkp/GdtzWn4vK/lPckBO3/V//NnNSR2empD96m+DLG9p7YRedfmkCv9R/FdeE1P
         XLRVPVaXQbE98T8LL3osl1OHRsnBwj+mwoLqEeIx3kgBfaAQoL/Ru0Yc2eKufT7aaRNZ
         1oeIqA7vkClv0YN2YofrzyYkFusMcK35Tmj/McoLKXcYxFg7yRXaMA5pawQJlCBUnT+W
         n60pMd2MgnlwwAeg+4+2RranFbBxoF7x2OFMjiz6Y+ZLWWKolRnwEU933Cq3E6jd8pCs
         gn0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=F7wMJ1eOAjvOIE60QsUQftXVoGwMNwJsWxSXxjzXrJU=;
        b=icFAAeu77l4akMHkGjX8U0nF6Oyqk3IKDzg2mlL+6zfxqCaofxlCaaFfrEbZTQQkQY
         e2Kzo93g+hHPtoXgllWku60AdEQqYvucL6yu7pJyw1LdIfGplR8JtokdLQ5qBXM+Ize5
         r4Zp6Y5DBlp4Ek3MrHnU693kifRDCfpaIrnOsOG7h7hjpqflowfBGT8JbVCVcVrpjD3x
         csHZjJPYty8oFJC+s0hRgXwtI3Ay6GPl87Bgh+95zHw/hMKpTA4kPP7wORV18wS4MD5P
         WqBJZne1F3CluB3Liq34JqGXavjzn6J17knK4o+C6Nlyvtb0QMB0jss5k1Gc3IP2wrd4
         +x+g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=m5vdB/BS2S/K0FWEK+PxIOfllhFDHrgJ+uPQ/kzOUB499QZXzFfm2dlHfRTOto9JP0
         f4KWTZn5eo+4saogjBkBDrBB+39pQ/KX4wfUUp0d537yXQVgCQDtyiJ02BLUR9dhYGTI
         Yn8CNZ7Ye7oTTRxS6Ppz6cfSRWJgqZ9PIq8oTGtL/qtfqFLAapIeVeH0qJ+6Pw/j6PC6
         jYbxHOrKgMfXY6NJsqS9zLi/jzVzMvFnypvlt2W+4fxIYVSIAYWghS39ZjJpUrP0Pzii
         sSAfHw9NsYOIFvuBjJ6KQm6ACjeXdLed2QYqbOEEy1JNYi+Lqusb/hp/BVkdgK8tPtZD
         pJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=JyZQEfd+Q8o4DKxXbbxehaH6m0FNRf9uxiUyP6VYf0e3qatLAM1YjqMwMwPqaKNMCh
         HObtr2Jewu2Ues0K51xSVrDXmcN4dNjz7MS9w1ONYE+IT2lj2tO3eLjMFKOkfowe8uHe
         Diq6XfBd2QgfYMDR8xHenhX6uofvTsUEgL7IUUAE8fT4irzbkxxC7Yc+fTWnViubxksZ
         iThjbBlM4ZVDx6isq2uvlXeVQRi8G87HFWg1w3Fr+LrdMrtrGfYw/H/fWBOjaDjDH2MR
         Os9flLRK+2fKzGy1PA7pseGLWLh2mrhhoypqEtAiCQmo6Yilr1D46FhFMJRZANkFzV6k
         scoA==
X-Forwarded-Encrypted: i=1; AL+hErGE6IGrkkh4sFFZi29jRgt98JF6M/7JfRDhQ/AqxSUpeotNKV5xhrv+969jXPTIrkRWD/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kwlenMBNbShOx7ZIWiKr2exeqCQWgRJVFryJ5N8GkpO3uDnOK
	O1mdvpQr60yjME/i2zX1w1Zrz0srYKN3lBPWOd9tMVUa6kw7EEbvO65e8XItaP3+U6x85WZvu+3
	Dh4+BpIldfPucbqclMxkJWtPBraM36Xz3I1UBVccO
X-Gm-Gg: AZFdTZfnAUpuBz1iASt0aT9Y3w+7RAqRRUtjePFoelfBi+tOs+21C6R4r74YVVY2rw9
	0jxrKSDGIzj+CTA900DdjORpgb5FOR72Tyc2OcLd/cw/Zduawf7PYjnUQLkhji691WtBOerqVlk
	uaVURIISSwki4LP7v2RJFYYF75pXXT3eTBVKFep1ifB9qnjaMGtk7ma1YnUjklpv2/b9q2MgIH5
	MUhnL1IyzR6xjnZUGDiHl++6UYO8sm86u6L6xgvXE5B28WvhifDWeOfzT1L2KpJnbs22TkSZyQf
	iP4jrWVTGgVDRepwZttqk5PSIEhkHFiFE73iGAti7aE3OiRfLsXIyvgUUk8ggtrE/2nUotzXHQi
	XheddzQsidwdAPbsball9kMiT5Os+ui9YRVaqUQ45dZF6tcLX7BUd5TQQu0IRot53isE=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian
