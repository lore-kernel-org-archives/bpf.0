Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671596;
	b=JFKvq8tQ7ifW6qwiE12UggLBXmiirQKSgT61kJSF6xbRnqSa3V2McMaGQk6gSIdYKGFP
	 CgcHqSBRHMQtBGolNKWIEyLHNvz2fdAncN80mxr6UlJdXzMArC9zkeHHnd0+7KnQnsAd1
	 lBUaqrj/+4rHpN+Nds26PBxMk/9Hjnp/A4/G6y6ERJhjZLN+jGbmlyPQ5PjnE4KqIOGTU
	 ubbuiMzwXqjWeApnc5K8h3WS5PPzpyiGruYnxtK7zgb+/JngMLlhZK2NStvp68uA6ks0N
	 zXkK/J93DSKJVlMKGacRh5HJfInLxEMJa/SVfEPjPsAo9R1msB513GdYxav5RaY1Teg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=UlWGIgPyI3w619GAtbzXM5PDVsbnKm+1qWt1fhOdeR98EnCaofAJoxiushEwU4WoEODl
	 2pJkW7dcCxX71V2GkgM4tL9K2waTUp0oaf6ZKewdYN/MiRQIfPV2oyhzf10MYnnSwZwxA
	 IIAIpWBsgwYVqK0UoMRQJI0Q1gHWOQTB+4V818bMwu154LjqHSQVo+CfQCuMwOUOUmYJM
	 czE/Jw5TH4TLU8ZBV+lh6+L39+7E7a+yfklLxXdH+S+/jCpFUbxbiIomYh0vMFbAZQSCH
	 rQ4l3/kv6dxjrwVUHYdxm9Jx/xgU6JS6mYvqsVZYw6FuxPH2fulvlzgIwUCcF9cz9BQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A852606A333
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A852606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55df91cf1e0so35921cf.0
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=S4GyEWhGNn3gDENGUDxOxGnbSil8VcsXQZyDLoNHjA8cXn86q8HEarb5NvVcrD9bWp
         YM9Zjy+4euseeJIvFBjZMDalfW94YdD2vMaE21jCUn4izIzYmI0BVJ7uejfLdKO7qVwL
         bHKqmTDOmiN+0qWbUw+WcoWYhOZPyShS3K4ozpoZ9Y3vjRCEpxHjiXub3yFeb3d+2kQ+
         hsSN5ykgNHP3p9k8ywtcMFAnpvGEMy46x/Mjub2OHX660uqQoqe+Sg28k2r+ycawiPDZ
         q52RLn2Pk6ce31GtuWrDSYz+FqbLDCiZotpHM/E6Agqfo/qAB0i2gZIy0mSUjCzMTbGc
         R37w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=t14/3mvjQaXnYRO3iNgLsyjprytWVKaevvjHtew9Ypo=;
        b=lTzprGAZzr2qtzuRE5qHcitxKEg8NE6sqcdvy795UxRJtY9/3IiRdy9hvQ6YWbFItU
         Eoe0kT0Vzd4nkobjvQvJsX5oeI2t70QmalqSE0TJ3rHEX+QI6MWcRqKg/WNaL6F4EIzR
         sYvsHtE7v6hhbkuwCfM9Eb/A/y0cI5F1AVy+KR2uuJzvbmYd7RHnjkbqZ77r0YWRD8uk
         dhjixr6iLkTm6MeIdu0oe+z8CPlz/YYBXCvWV4rAXu5th7QEsLPwELn/pPWi6XkZijqD
         aD3hko6/TzAZw3hsGpu2iZSoYH0bN/sjCxRi/vkrEUIb8W6vTT0lEemzN7PwMNm81o+B
         fTPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=gYKOpguTZhpHlnzp51/DKhMC/mihc0elfdG1D4oIeoQdRxDoVIOrAEI9+bLCmIgAWS
         dhLGpxmO5eyP0BObYfNYCqnqevIlupl9m+1Equ1c470tV2AD5HoF1Aqz6Ts/EM06kIk9
         tBQA2KcLgfh2Yro9Z5jBtfCs/D3WUDZq48RAObDbwwIROabxBxqyeyxZ0z3zf+RXIYZ/
         QixdygSorqHvoa5tLwx5M7AScfxJcWegcb24aZdftxWBcHjvn5+0mtNOe/wccSRKMZBN
         ZQG4FOhikZgYikTsLJvulUaw66DF8+7v6OzrhkyGsu9JBAZNuPV4k7iSQ9a0YSizlo0B
         ULag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=xQhT21OkDkFqjyOWixqBvhNs+1wPEi6B1d6NPw5/LU5aWy5H5Lw9/9ODHYtlFg4pLq
         2vgsb3viqGcSXqKGLWwVQC1Qw+p7smrCyrdaf3IMruYkuHrzbkm16Rl8jHOzdvA8B7vg
         kGc1yWcUcjYKp/ecoO2XLlKtJAcrb/6CCeTjxs1Bkud8+ciIM6BJvrPY0ApDSIuFFJ8M
         ZMXEjcYjySnIzbfM118HwQOVTExvsnFm1tvC1iE8vfgvqFYLHrfDQ7fALvpADoW9Eso8
         jUUv9szr4/a6gAxIm87kTt7/+9O3v44ECOxqDv+futuuR5/2Tu7dJi/mk3gIH3LwGDG0
         tbjw==
X-Forwarded-Encrypted: i=1; AL+hErFOScZu2n80N1Ub2oMngOglYfCBovMB54kG1xHKg308qHOkoMUcHhga93watuYD8D9tM4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XKHNvixnbvtwXQuQCVxSLEF6AdWUlxuSXd+sypE+J+OHj4l0c
	cOkC3K41pKz8l759qSDtV1AS/dAbTJ6on8dQCw0jj9/MQdrlmqKdt4MVuhgpKvhfTtB8a1vNRtt
	2U0jahyeMgVYuZys3mKZG4Q8e8VXwrB+CXONnyxwF
X-Gm-Gg: AZFdTZe9zEGCuwhL7OY9FHOrxR3kaImkgLA5tIBW65K+uHQzV/gGnBGL8UQ/rp5sME6
	v3wAjBXrAdrMwYZRO7sDa5BeJG1OYWgm+109fTunyKkuEXKB79XUM1wR2j3haLEGXcHV4eEdYz8
	l0x8qdKYIkJft52K4XdBCtff4rWBFon1ebQOh38wFIJL/ownzMRehdw2ZI2onIgTB5uMqNTlmaW
	iMO7AAx9vufnR9KY33l3jI9ZWaydZaP0FIZ50AX5Clu43i6fUWfcARihdAZyCDKo4P/XZS7q8MW
	gVtXWhTxAazQ2QDh0KRj6mkFh+eHn1LJoLCowXAmIErJE0igV9n5+sYe/u30WcWc1Fj3uqdkTDo
	LlX2yAbYEihQRNT6ZZheSpS15jfT39VYSQKq3ICYUVNE1RmzMnY5jpcu7WIzvINevbLQ=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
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

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian
