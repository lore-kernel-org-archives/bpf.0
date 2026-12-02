Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230463;
	b=2D+FeJcpD5AqQklxUAY0VIIvtxEMPs+YKHE+r6Z1+f7cKFCD2NWWLji4oQjpX4gyADm3
	 BX1lBexIsJszCGS717PnTv4whbDmRqQ1Us7lM2tSxK1iKfpTNJpFHhhn4GFlZ1mIXokVO
	 JHLn2S27wAXsiouVxh01zML+vzXnKQHpmT+wcT0dVgD1wfG1oO9Q71PSHxx26YpsxlHAH
	 RBnM0PULsLBNchYDWZmOnKerowzeB4Mylr0k2fS8ECDqtnUlPxjaLUgh00oQlaY2w3Ngk
	 Re2TeiCa6rO2G1aywFuzYbvN3P9Fz470yCV7ZrhaAclIJqSjuqb2wIaUoA0JYeG2e8g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=WD41FeEq5wmPNi/9MDwfTajpw+m/CSYGufX/vDbuO+3AlE6sfHraJhcw4GgPKBaZikQ5
	 mYsC5nORQ2h+JbeL166OiogQvNIIMFPGDlmryd6d4nhRDDpWwa/foURS3dClBY5mjk+EP
	 WI8ymoCDmgA7MThSxXTr70SJzbIvCy6ZtU/1KBrHKxCH10SDS267YVD+K5XhI+m0f20Hq
	 79YIWYCW7hkSAQdLuZqnYr7rAItYVpMluOepQob3JRbcgIu7ZWR9Hzf0KqPj7l25/1vK4
	 5U2RJKvCSNWCZXkONLq7v7c+cqZl+SKnFil51T662x30piYuQ+m7KiY5IhF/13Y2e2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB892606A32A
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB892606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b587538a37so20002068a12.2
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=YcPC+UKH4xfbnSCN7XEIl/+LfePGb2Fcj0ikAv2DH8Hm//Xt+NoLtPnj57HdntYn4o
         Rv0lygBLW6f8979OD52OX7BZ7A28hQMZ59rk/sttd+xv+kaVOakJbCtNv6/6noR2mjdf
         MgES5PEAMXbuSkwUfxyW6XRYiRcqXRIgCWEzrMFygjwRVztNf6zBHhHLbn2olu7/i0JB
         NR8C/TV20Dlxt3f3vERx4HsOUP8Lv10YbUIyX8orF4iuAYXgLwVUAx9bP5K6l4pFTu+P
         AT7vyyiTeKdkW7NhsFwFv8W84OOEezYl6VnsZk3uzZr1HWykL4B6Een3zUcvIlAc8ULx
         SoOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=Z3CtItRvgk9Q8Hz8xIyHjuXHSK0ZgCpNhb6Mo04TjQ8=;
        b=NejzbGSHXcpddBVde5G8SYY1HzwLnqYeIHi+5+0NKX6fK71SF2PJDtxd8cpAZQBPu5
         wItwhHskiCI9mYnMOOZj2VGhm/5HPr6PRpnwC9aFVag5L4Lt/Jd6VrdlWQTO3HIju7m3
         uZmF3DAOGiAq32F/bGBKpuRKZth/e9dSmWG0tP1w99gnG0Dt0iBJcqMkxubD0ARG+7en
         sSvN2Iy4XiZXGYwn8gGaYcG5eeBN7gtNUIWpvNHiOgJlRmj/T1C8/p+aMSstCS967+Ny
         vPCxiPMbU8ClwRVVFWN6JY9NneE5Nu66v0nL2Uxo7AunM+EYhpylOVZx+PYfWkE7DmSS
         1IiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=ffgxc6e9bhFpQVCsl4liMzuraDfAqdiQAgd5MXtXDzRq68aD4zzuHRmcM+WyNMU/WG
         cL6ML3v82iL3JEseZ3iVYg1YHNKJZk9B/6gvPe3RR/IDYCGFWJPsrlm+wyJt4tuJEa0R
         cJBEiDgM9qGBvJFX7Jg55SyICaIe0erTYFsTDFkqiis3E+JJqBES1e1cmJSAD+W+krzl
         TKP0mhWaNY22bxqO7s+ckQ4aGTyKMm4TUHjutqEZ6VOgtKz5XM8+RUNiw4FTuFMD3i0V
         I8Nin+MCJHiQXBUANy9ebcr4Q6pz6xs9hIRMA67UjMTKLhdsMB/niwp2EbmB/fpNGs2X
         H+7w==
X-Forwarded-Encrypted: i=1; AL+hErGxcsFOp+2otdHMgjZlUn0eP6W3EC4IO3bKJqtKxl7NETTHCaCxocfZ6fyW7a8U2E+QLU4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zu3tY/IFvdkgt8tgtv5imcQ1Fu0Cl0soWrJdYne8hRZbGbxct
	zWj/CR2gLqhXXXkhLX709iw7mo/QJpqw0iFIH6oISx/yXwuDvpXo2CYddSAJS+HwDems8F+30n1
	fdTZUOC7LbeNHf0FyqgqbeGXGzhOu6jd46/8rURdwAGQOMBH/ZbUbzgAAh55/Fg==
X-Gm-Gg: AZFdTZcKTaRYav1mZCstTaIPHojUOguY2iHKHsk22vPSZ8wVT6eE44vfbWk9L19Kg9R
	NAUlwkkpuXxUpIrqaI8WuXCYD1Vc5hJv4D9M6V9QvwlOpuNQXEPyVv8BeNRgV0VXHtdR3BlDHMb
	kW+ABW80EmSEVIN0Fws8FCIIKG/hpExb9TzLeUFBfurmOwbfs2PD/nYDn4VOG29sej1pt0fXJ20
	Eal+X1Xf7OizyH3iXAM+srDHYE9jdV+uel5bNtgsmiJjgYtusY9Af3blcspk3v+fF0pUIWlpGas
	D0iNmtdD9Qvx74a540TFfeTlNM1EOq937QwJgC4asaPaYhQ5d9vy1V1WXRNSRsNZcvCyXDHlYpK
	7X1M6RuAl0HgxQHq+WwIkqB2MryJFmFsVC27ZbSItpP3jNNwRRNiGrLmMB7TQAah/sRDH8jDaXz
	sKQq55ez2oEwIXMcG/QefV4noeIfc9O4kFqH9YkoyxHPYAh+qDc/PWDGapfVVKzYnkPKqjNmMLS
	cAO4SAT
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/
