Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796315266;
	b=HhoV08CtORmTcJyB0GkeihQQAIDUP2emQ4HKjZc3GsQ1tMElxJs9/DwPYxEz3VsFkgNw
	 baCuOaUKgQO8aJBtzLTzQIAb0T0BKWoCrnjdBw4A+A3XIsS8iXQBAX+owpba2eVsQpjR/
	 UroHwmxIQ/ovlFp70IZfAzSVUYGlRwd4sKyMoPEcrTMdFpVcEcbf+RykZEYTiZdDhB5qi
	 07U2cig0w7Z0gCk5Aplru7J329akF6y7awOtjDS4CD3fdfHeHJcfdj3QFKoOth7KXVAnD
	 3C7kOjK2rdhZzw08M4SLqgWeAlip2VHtdUaBUQaKOQYkuqM+hQ0UAd/jbliHF0dUcnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
	b=0Q7kirFjuijX6be99eDCzBoZsNIyVbpQhEBRqexbLuR0SdAPb7AeDvmCmvWOd2F9lDlq
	 Ralk54Jij14IyCKQYunOVI2ieRMZ6Z1HZYBpwc2aXfiEHeD95thOMGmzHJvmV8Hysgqxx
	 TrYJ6njSgLBoCndn7aeMKFm++745ZiGHLeWWQaJr56UDDiW3exJLPngHKHTiL3GeRdBMd
	 zgEejJY3AAKiJ+CB3gkVVDEeJnLLGUZ93hvjQwyN3dENgMvdCg3wR2jASsLZINyaEW5Fp
	 hjhX9Hmar1AZeEYXjrnAih7lHmFT+36xsyX72VP/fBuVPKPshBQ6BPPtw9xUH7mkrJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALFooOBV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AD6606A334
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 16:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66AD6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ALFooOBV
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c525912ac21so10369766b.0
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 08:27:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796315265; cv=none;
        d=google.com; s=arc-20260327;
        b=c6PpMoal1j8QEXfE56QQnhqQddU3IOxs9kWZ2fyqGPRo4G4PHj9ALs+6Pkfg6BBprR
         ejAnT2zBxSJhJiHhfriZ1zI3xiE0rCjqRsLH0hrRN8Z1kC5AxYE4ZpgGPFqNZObdCGHY
         aIbc6FWkP7L2NSLyleoxlofnWVGCzEQy95gZCzB7mxpER5zjkynFv8QjE6LuYH5lxJcR
         ZsqvP9EKvGN/25hw20RrFHweCEOpmZHN3yIjtW80JNxjNnWCyc24HWpBKY91pr3IZdmF
         CnAStKOQRe1SAE9KJ/2xfolkS57lKlOQG7vAGRVFckI/sWW6/Wu2g0bizfR3b8v2qTCd
         DBJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        fh=Zuo6YvhWJBaYrf7z+x88jPesGFZiJhDa1Q7RAh3PxL0=;
        b=R8hSrQdseQP43bRzA4lBEQKis5A2RoAnijV7SB28YOIglgiecQiKfKoxSQlAIALa8k
         pu0CcI1D07VHlZFPJRqVDvznGbwtIXGyy3qCzW6E7xbFSNygQY7VDnTsXee1HdsBHRFV
         kiYPj9fhHdXkcUpEZleLOxSzxBnsYOnkl84EfWDTbEjVIvt882IUqj+Cen6lPdzwd72j
         LffQ+zO9Auk+AHuvcNltBudvUMMtTnYqiB2C3y9zNQ3A1msdS8lOszXcnzNjsRstwVHi
         zByIj+jTkR9jGenZSCYaOW4k6MrvV/mSwBEq+wjq56kcaNcfna+B5pEurb4nA7bsA6Dd
         94Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796315265; x=1796920065; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=ALFooOBVP/Ot6LK9cIoK2rW/c29DtFbd6tZuzJyKCJKXKBGBo1PSrhzh/y/+ypONKf
         mFOZW22t5dOAHVQhk4ietTqVUQXWWEluNmkspRIdbt4AD2R1aSyNz6mLb3HXno34xJxe
         UfpPAiWfZ3sciLgJP//Bj+N2JJ8QsfHALwVEraYenNIS0ZGubsbXE4JI2uXePPufGOCf
         OFP8flq0ruIJp5PPq9r/i0QHxg7YycfGHKoAUj9gWE172RndIrGcUhnIgpx369ltIAlF
         tNsdgFMoZ1Hd03H7tx6iBEU4XvLT3Z/VMc2CYPR74+3pQi5EsW8/TVUF2p59lIrs+AA1
         K2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315265; x=1796920065;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nyDpMW08dY8QgMmQ0R3quDb0MxYYIWaf4yGACtEC4C8=;
        b=hs7PMV2sv+ckHLOmfRwhBQpVarn4wBaH01XdAmXuNILAw/MvzUVQsuGynYxN/Exv9l
         zxaiVBPcg1JPpaAEvWUW0g9Pj8cw1BWARDuP3O9xgqRafxr3eYDQ2NxmaZrv5k0YotRP
         mqCvmFfAoNab5+9s5jV5OeCTp77sFaOpDBg8Xx5GzrOE5PypbPzpdNKrs70JrrdFqBKN
         9b8aG9DYnAnAVJbDwxIHwVB/5uro/gBIMyrK7O5eH0VOjhMhbdAb8XS3hlsNBcVtSkch
         Xo+49dEVHwXalMwCCdk/+Zh+51Jb4U9van4MlftPtrvf/mTrCrXStL0PAXAJrmpQ4dwH
         sWEA==
X-Forwarded-Encrypted: i=1; AL+hErE3UnsDHPiO8037S5caxiO2vebdkdNUKz3yIIDo7QYfkFc+Mc2A83ll++MV0QoqWbecjEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ty2PtkG/v//VtMlZvHU4qU0Wjaj/yvXK1EHlAYzSC2x/uH9Lp
	s9/GMWCgrAlSQmhTMynNlxRLQNkP8za5hxHNo4Jcu4biMGDZr53uyP2riQ/4LUKnFcfPNHURduV
	MBMxTjMWp7l8hlQ7/OuynuuFCM2z1bBxDY9GijdDW
X-Gm-Gg: AZFdTZdqHD3CLk1/5i6Xw3dpWQ5c2yXauWz+J6muqvmySHgZnErna+MUNgXNVKRHxRG
	pEpFyDG2h5Gi/oalV1Vqmn7fnLnW26UDKJaxcZvZJQbee+yz2Tti/3/CICwRb10VqFOKMG+MjRV
	12v+dl1MzBlcNZiqI3wJ3KF2JsQk0StsLit9RaON2EF3/j6ghiRxWoGOVsAvpiSRTepDJcsgqWG
	MLFvfmO71WhL/kso8p3usgVp7kFcbli5GQOjCEDbl1vGEztd25Fn34AqsalTaQZjCt/J+y1RzrI
	6sc6LW++ADpisbwQGn5zgdRiQKGC6NPwzE3fMjmsYjhJLiPwHmfjYOCHE1LoWe2IRxMWWKWRN/H
	QJY3gUKl9BgW2GGZlYbcftqplRhzUs/19J2N7s3Wf0/+q1q88nujVc1YJu3lh3s0Axje5I5ZRmp
	eH2WNxt+IJqFuEcwyN02WjNdOgzFEWfYTpCY2KOZ2cw+H7U4m7mZWLvgEmLMESy1h15jRet3TbC
	IjX4/HpGhI=
X-Received: by 2002:a17:907:1c9c:b0:c49:df95:fd0 with SMTP id
 a640c23a62f3a-c519ac70721mr2620749566b.48.1796315264219; Thu, 03 Dec 2026
 08:27:44 -0800 (PST)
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
 <20261202023920.595207-11-jthoughton@google.com> <sashiko-outbox-244732@kernel.org>
In-Reply-To: <sashiko-outbox-244732@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Thu, 3 Dec 2026 11:27:07 -0500
X-Gm-Features: Aa3M54q5v25iyqE6HGG_Z5FXsu61Sks3hdjSG-mR1ZsGJbbu9E94uOG1_ZtVkVg
Message-ID: <CADrL8HVa6Xiae3+qgJ2qQ-m-JrEwY36RPzqiVMngtSpQjZxsDg@mail.gmail.com>
Subject: Re: [PATCH v2 10/12] uaccess: Refuse and warn in access_ok() when
 current->mm is NULL
To: sashiko-reviews@lists.linux.dev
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
	bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, kvm@vger.kernel.org, dsterba@suse.cz
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:53=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] perf: arm_brbe: false WARN and broken filtering in
>   filter_branch_privilege()
> --
>
> commit c51cfe7734b475135fde7076d5f8a8f55775551a
> Author: James Houghton <jthoughton@google.com>
>
> uaccess: Refuse and warn in access_ok() when current->mm is NULL
>
> This commit adds uaccess_without_mm() and updates access_ok() (and x86's
> clear_user()) to warn and fail when current->mm is NULL.
>
> > diff --git a/arch/arm64/include/asm/uaccess.h b/arch/arm64/include/asm/=
uaccess.h
> > index 9f5bd9c69c249..6ce7d0fe3bf9c 100644
> > --- a/arch/arm64/include/asm/uaccess.h
> > +++ b/arch/arm64/include/asm/uaccess.h
> > @@ -17,6 +17,7 @@
> >  #include <linux/bitops.h>
> >  #include <linux/kasan-checks.h>
> >  #include <linux/string.h>
> > +#include <linux/uaccess_mm.h>
> >
> >  #include <asm/asm-extable.h>
> >  #include <asm/cpufeature.h>
> > @@ -37,6 +38,9 @@ static inline int __access_ok(const void __user *ptr,=
 unsigned long size);
> >   */
> >  static inline int access_ok(const void __user *addr, unsigned long siz=
e)
> >  {
> > +     if (uaccess_without_mm())
> > +             return 0;
>
> [Severity: Medium]
> Does this cause a false WARN_ON_ONCE(!current->mm) and break branch
> privilege filtering in arm_brbe's filter_branch_privilege() when a PMU
> interrupt fires while current->mm is NULL?

This is right. I'll most likely go back to the v1 approach for this
series, so this won't be an issue. :)
