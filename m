Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796838901;
	b=FOh5mEcnjZKd5c3pNH6xsT6rAz2yhgaoeUgMClWprVFFxwU1u0r6LqXz+4Kg/IOX8roS
	 Oev6WKzbNEzyJnW05Sj+31lv96gVU11H/FE6XCC2v6lQ7KItJj1sL+ohlWXgShXdAilyn
	 33E4zLmrvh8uuVv/JfPrDC1Xs18IaQllL4+62Vj02lERffG3MVokbE0fWyGGVZng69SO+
	 9Fce8IsaU73C3dmpbViiC01A1XDz081uF0TOxXMEdGDk57VIcvUuNf/meAWhVf03Sn7n7
	 uSvIHQDMdKvoQhP9jdV49j5Tl6EOtbbbsrezngYbRI0mWF3rH3MH6WmKSwKQSAh/vcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
	b=hDPq1EGC5eYwtWisQfTBttj4Cl9y/D8w+DlruBV5AmHqbC0gldHHW6AnvwZKLk+lfnHh
	 wPx/8freu3QmxD3eP/BbvL7/pKUivA0ehM5HCZupJ+7RcL32W+THTdg94klCbJieFiso3
	 AQ7iNaLbks3WSrU8vAl5869kSn+M5rt0xrxWFQhc/a1IYdqAya3mm2+m7Knd2D040F4y3
	 /VEJ+UjdEeH6sfaF8L2w+Q4MxvtNwcqKCQ9g+sy6mMHclptEQgaOBa+JksBPtvBMPp92u
	 IKTce3EJBfAFam7HypXA5yQEYPveXZOsHZZYZNC00TZgcwo9yh+ioA+WTQKsQFABKPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vfl7MlzI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2530606A325
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 17:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2530606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vfl7MlzI
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c52640e8b95so233542866b.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 09:55:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796838899; cv=none;
        d=google.com; s=arc-20260327;
        b=la4Ydu+LiEYhPhdD6f6M4aVJekgq8K/OmrknWsikkmoAPEGFfqYg17GQyjYVhEQ/AG
         b8xnyt+oHw//lJdcqayTP3gpfN/mtriTWAAWCVCBzuY2G73ONOoTEoaHfBXQc5+NJpkg
         u3gLNPzzfzWu4OoX0RS5/FTvzEzbonZAAuYjpGNoFjT2LkyCLo36572DqxYFn3+mnyjF
         +sLLvc0VICz5FGgyQzEzP2U6bsE5LX7zn3FizrnPNXT2Vo9GEKKDvNQVDIrcuYtMtIqf
         YKyLIEhHE3f6GCzzInZmgGpuISWs2sbWOVaFRefowxIoVmO071lbFAklZDdCa+D+F1Um
         Exig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        fh=1bVpGw5KHY+5Ejuo+Vg6KliHOU9ZSJvJsmakOyeb4gA=;
        b=ocyRUEyGOSofzVW4RyR7yL1EwgFgkKQKzlGem6hl3OS39PG0oVGXsJELLYL10Q1E7X
         lJBSqLFTgs1cybhiVP/CAmVmI0Fdtxh4AkiGDP77JriA/r1maWgQtbcW6JCVRnjqD35Z
         YlBG6eNqPa+rZqahM0+qVmql7aZ4AIdKLgs6cCOeOdPlHDKpCQhj4gVCQ+71Hdx3hi4m
         +M6DZ0HXkgiFQ7LMFfgXzHX7XC65IynPmoozq+8nfqMZjFEsPj0S2b6unkDGRlzbpNap
         vLeJikgLzvucOLPC/rWRxvSk0lVqGCIkiqHl/FoEF88FfH6IuR8jOSRqhkoAXJE9MHAC
         HdmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796838899; x=1797443699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=Vfl7MlzIH1LFyK5ZnJ7yxN4G1B6KjllavLURWSiMtJUhV9/pgU5rO14XeclerA89uO
         47weJ1U9qwmJnNIiM1HU6G0xwkkJztpQB1W89ZGh2d/3vUStcYC584HfGVXFAxxBMwes
         eoAc2HfXD7Mx14CmAatnLR+TovBpqEucOG7fYrNA1Dnyksf8CaFR51X0XHY9iPmF7fv4
         yIKLgn27OeiNGer54YrvPVo/nNZHCCRaRYeKThN5Et2Ql1fAI374jiKLn17Yd2UGlCFY
         ZzrD5U6VBY+uzjauplj7NtNJ6i6AxAZWPd9ZPZDXXcKvdS31a2Xj08DrGWRlLoz8lFJg
         u2cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796838899; x=1797443699;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=56IR44rqrEQ8JuD2TeTaR5YOHIwMTIT6W6/faLNHgqo=;
        b=XT5m9O5V6t+sxMx4P1fLkpjTbuC1uaZv90/LWBc9yG1cAMCgZLdKBhufpIzsDBEY0V
         C15Se59IapXdZOdkcwrryAdHLXplFgPp7A5n1jzBYverIZ7PrYmlV3RQxgdJJgpxGFYb
         9f4+rwLRXZ0f1nNWrCTDjHS2oow53cAvzp2lpy7ErhLm3giAddpc8eTuSkAu4bQXb27f
         WWhO3tmdKzmB6B6Xst3y9ZZZ2sSbUtiE6aZyOYmeZrrqCkgoy/WcDoL9pj2dUIX5gfxA
         gcuKU2/fIaJgfEYcbZXXlso7BEM9RKI97PRtDKYsSv+ta7lSNV5nHGjU22AU8HBTn8hP
         14rg==
X-Forwarded-Encrypted: i=1; AL+hErHd5ZKJe2rjAw9eYfQNt/kUfEchvint87DE5qG6Uvm56brBJ9hby5dSui8zU70RUJJ7oBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uELBAc1sRFG1v0ZZHSBlb+FtXT+PdYVuOWWGT07gNiHvmkmtzl8
	GLwP2NVq4LA2I8zNxz26zb7cufjf+4wp5h5hfhXba6HEaHchZS/yFjM0z/PFz/fxT2yjIMv/3V4
	mJPFMWBfcCKxBJzGf3YaG5JXIDPlEy18RemxSMD7l
X-Gm-Gg: AZFdTZd0Ov8LAT7lGlMNAk68Qqt4N8PUfzpRdUPO0zXF6uTBsDb/ovnYF9yGVyHTk27
	UZ98OfFiT9kqxts5OQwWLzcJ3c7pkZBeEb1S9ljw7RUHbBxwEaC7tI+Kg5SWCcd6EWk7lyWEREG
	MigaqVgg29+053CoOh8RuKWrlYKUPd3xsCJEALCedVjUhtegGHItJcgCmzbEQdlBVTD6qW4uKMn
	gDcrzS8ILz3CsmDFYR1ZrtS5oZ/oT49B452NJ0QHYHmJeNGnC5XZVXcEnt5evjo8LudrsfLib/k
	B9kn0qkURBBFuR1RiP0IbzbBRPO1E8MK+N8fXNHCKIBPqH1y/KjduLDqN7U2dfVz2DnPxJeLu23
	vZQRValDR6C0l8THDUIXxAm9RfPeNOV8Ygs1vTow7IP0k4XRUFDTkhyGiz27sN7pfolsnmkxBcz
	KSJcPnM79Odec4ItO80MSd4FjiwWPdl4zuGo78ZT5vUqSmUep8+b0T7e2taN56EYJin/fpOLVyG
	hQd7G8PLEkVMRgCAGooGVPVad98LZlxjQ==
X-Received: by 2002:a17:907:934e:b0:c50:79a1:2a9f with SMTP id
 a640c23a62f3a-c5596244316mr271070566b.38.1796838898980; Wed, 09 Dec 2026
 09:54:58 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <sashiko-outbox-259234@kernel.org>
In-Reply-To: <sashiko-outbox-259234@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 12:54:21 -0500
X-Gm-Features: Aa3M54pCYXiDLJBQrV4Ml3gTPukSUT2SJWN0QzkNzyhqTSwa-NxLLKwaMAuj3Dc
Message-ID: <CADrL8HUMn5RMdTCUM_yE=HpqLp=uzgncmdajX-OikTw70vLBbA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Laight <david.laight.linux@gmail.com>, 
	David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>, 
	David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:05=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] uaccess: uaccess_without_mm() calls empty exported helper under
>   CONFIG_BUG=3Dn
> - [Low] uaccess: uaccess_warn_without_mm() lacks noinline and can be
>   re-inlined
> --
>
> commit b9e25d48705306c9b8e1e4c4d2f6844e35888624
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Move the NULL mm warning out of line
>
> This commit moves the WARN_ON_ONCE() check in uaccess_without_mm() into
> a new out-of-line __cold helper, uaccess_warn_without_mm(), exported from
> lib/usercopy.c.
>
> > diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> > index 067f919e47321..bb8f5a111b3f4 100644
> > --- a/include/linux/uaccess.h
> > +++ b/include/linux/uaccess.h
> > @@ -25,9 +25,15 @@
> >   * that keeps user addresses belonging to a specific mm must check
> >   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
> >   */
> > +void __cold uaccess_warn_without_mm(void);
> > +
> >  static __always_inline bool uaccess_without_mm(void)
> >  {
> > -     return WARN_ON_ONCE(!current->mm);
> > +     if (likely(current->mm))
> > +             return false;
> > +     /* Warn out of line to keep inlined user copies small. */
> > +     uaccess_warn_without_mm();
> > +     return true;
> >  }
>
> [Severity: Low]
> Does this regress code size on CONFIG_BUG=3Dn kernels by emitting calls t=
o
> an empty uaccess_warn_without_mm()?
>
> Previously WARN_ON_ONCE(!current->mm) expanded to a plain condition check
> with no call when CONFIG_BUG=3Dn.  Now every inlined user copy emits a ca=
ll
> to uaccess_warn_without_mm(), and lib/usercopy.c still compiles and
> exports a no-op function and ksymtab entry.
>
> Gating the call with IS_ENABLED(CONFIG_BUG), like copy_overflow() in
> include/linux/ucopysize.h, and wrapping the definition and export under
> CONFIG_BUG would avoid this.

Reluctantly... okay. It's a small extra diff that I don't like, but
sure, I'll add it in v4 (unless someone tells me not to).

>
> > diff --git a/lib/usercopy.c b/lib/usercopy.c
> > index 9146c729c47ac..3d547ecb74df0 100644
> > --- a/lib/usercopy.c
> > +++ b/lib/usercopy.c
> > @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const v=
oid *from, unsigned long n)
> >  EXPORT_SYMBOL(_copy_to_user);
> >  #endif
> >
> > +void __cold uaccess_warn_without_mm(void)
> > +{
> > +     WARN_ON_ONCE(1);
> > +}
> > +EXPORT_SYMBOL(uaccess_warn_without_mm);
>
> [Severity: Low]
> Can the compiler still re-inline uaccess_warn_without_mm() since it is
> only marked __cold and lacks noinline?
>
> __cold does not forbid inlining (and expands to nothing on GCC when
> CONFIG_FUNCTION_ALIGNMENT > 0 without -fmin-function-alignment), and
> EXPORT_SYMBOL() does not prevent direct-call inlining.
>
> Under CONFIG_LTO_CLANG on arm64 or loongarch, where WARN_ON_ONCE(1) folds
> to a single inline asm plus ret, or for same-TU callers in lib/usercopy.c=
,
> re-inlining would duplicate __bug_table entries and defeat the size
> savings.
>
> Adding noinline to uaccess_warn_without_mm() would guarantee it stays out
> of line.

Thanks, but I think __cold is right. If the compiler wants to inline
it anyway, that's fine. There's no real need to override that decision
IMO.
