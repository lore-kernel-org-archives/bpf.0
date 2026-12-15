Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797354766;
	b=0AOVC/ha8gZqyyaBndrpqxUaoFwkQQ6wCypZUTWGBRBFnuM0kToLRXTs5VHYvWZilqKS
	 ifUdCYkkXVYXMxGU3eLE2hwWq5t7Qjw0KbUk51Qi+d4NPpH+Jm7KNTEQ+d4isMeHJ1jrs
	 0xAqasGzbnhm4sJEkMWjOEgvVqv+FIS52wz9zKmw6Y7NX8NOr6zm1TpJrtBVeeYCGAAv1
	 +UoNX+mrDtIeXSUAcMuYs8QRqxmYWADqs3Wb66jikAp68Md5/+axYtnTZWjvqUel4YbSP
	 VMyxfwzodyjJfJ0NmQhSvnlPbb0SmTeLgXAJC3dGoVywyFSdaXUXrvSwPWKsx18EHPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=wpQsmWHRG/S49danN+2G/Kq3Jc7GO/6T8w2rG0jzACk=;
	b=mWA/YvpO4+osUrFzpwlymmNbKC/V9zO98YBUgrNkKX8PGxRjJWYCLnJcmJYsW4N2pWTF
	 /ZGwO38+nIBGl+EJsDA3wuu5xjkLcD4EXwUe43p0wbhtpWnDY8hQVygJEazm/VDDp3wWT
	 JxLTI1j8DRFFxy2oa+HMgC/rxFvjDMm6SpZX4bj5IuUGT8pIT/5qbvD4w/iJ/JSg8oz97
	 jUqtldnbkgZI849h/CiSc/TY8a3CcaEvqeMI8yE4RyK3QR6UOqfrqIdWRMyGiNia6K6rY
	 yaYzDTuMhWXRLrciso+S5zPsQJojIcOgLbNu9hPIhl2DADy8eYNO1yZk6VMXbnK4QLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBPXZhcH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89A3A606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89A3A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBPXZhcH
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921df7e7f36so11270036d6.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 09:12:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797354765; cv=none;
        d=google.com; s=arc-20260327;
        b=L6gVZrFXeJoGAiTH5BWxXDjeEm2mD9OufYtU7VuJawxYPRzpUj+uDKkIWiCRW/wiGM
         jsxcuOwPHvqwqCdHZ8XqFgF5jQIyudTLw8B3K7eCNNxWlIghHWGZTKan6hQyx9YjglnK
         7q00k9NXpWgRLO97hPITrh3dF6jV+ux2bCaQrAAuuRHinhWN4mnJPSdJXitWqUrrT3jZ
         eJjmlTEk4qVqvivfcjNjLfr7M4TDMAs+TDuvm9KdA2Vg/Z1MEYU63eGZXzNsQ69eTa1x
         Gbp7Tpb8D5qu8SSd7k6F/fRRjSxKAFCWrLkHpCMdjv2kodb989iUecXt6/vZ9ZVXGmUP
         qswA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wpQsmWHRG/S49danN+2G/Kq3Jc7GO/6T8w2rG0jzACk=;
        fh=GheExqJTH7N6zcLIqNH/G2Vw6y/RVk0i0QD0zEdvWA0=;
        b=aV3pBXWV3de71AlUgSJmHr0a+TFECkR8mxo5D6qftsTuRzg8aMlb7jvEPR+KFK5/rC
         bwI0XkDdUctI4jMCVXBUbglf9yPPoNnxnt2n+uKHUXlgZBwjnp/Oq8KfBgaYEvAHErOe
         omHkES55vB8U/g4ak8x4UYqvfZJD5e4Emp/YjQogogFuqr05i4OVhFmleqTynUu57szn
         HLlqiOoQrYW4ZCxMS5chHrBSSogRoFIhWTF0EMBiWdBZHNWJ9S3DpqXSZfyCudGWwIGJ
         WJNcIOLzsQVSHJicc91QiySvs7qe6l5VRx7O0+lB+4qvvNV1s6/CzhdCyV1EKC2OrqJZ
         FftQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354765; x=1797959565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wpQsmWHRG/S49danN+2G/Kq3Jc7GO/6T8w2rG0jzACk=;
        b=cBPXZhcH1Q6HZV1jgpmK0ef6Vgg2IvFL8rTkypJN0pQRg2aXOA1VTJ69/srl/C4xMi
         tUQt/bvpxz0G5Z71WV81zlXhbCtiTViVboqKAGNqnd1/YT9OZZ7uFYtPOSMW+mvFPJ/X
         7pu53t+UL720wx+EaYiaKkj28d81oW+3lC8dK1oqF9sKxgKh+6XeX+oEL83elS0V6ydi
         KdxLApj8QvtYFgVEoMnNZ6+TnZ1tpY8FvobjA0lmhYa53k2AGiqnhpOw7m19YmPEjAL5
         G9qqIwBPLVGfQyJJ3AOpxJxTZ7rQhgI9gkMeaD2Z9cmbOE5NSHCywm14OmknjYRFudVi
         /z6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354765; x=1797959565;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wpQsmWHRG/S49danN+2G/Kq3Jc7GO/6T8w2rG0jzACk=;
        b=m3OfJYXqZlShq1+Ywg7+1ReDWNZ3DHJli9fH6nyqfjBi1Dlu5URk0Hsz+lUjnfeWrP
         xkRMquur/hLXunVhObTEWzGm/2tp+VIA/ldIFXU5CwfbEEm4WM6jnDSMbA4bJvRQlWFW
         S9i/i3J9rlzAlp5RKCPxbPJw//m9SE3D6bLJGBa7IMW2NmDd8q14GS93CF7OSD1g3y9F
         9RODSpXD62FQALe8FebVAm276kAXgVzRWR3SjUM7ubiJe+muViy3AU1RSpgIOAWgyf//
         qMwqYQjycjNZF1ON91JaIZNZaxIE1fmacszkWDyd/vagI9+6wKOWZEe8XkV1F7uzEDN1
         eUUg==
X-Gm-Message-State: AB4q+uFL3iHkkLIm6eqBfquCrDlt64jqretAMueomZG+DA/XhWCo4D9n
	HCoaJ1UhSU749Bq5yGGY0a4b1uylmgLky9xiO/ZHo4PFD8lmiTLbMKJAPaY7RXKrk1wFSTb8QOO
	UxYZA4lccxOuhzTqU7jWNS8hKD5QWHPfwi5ob7xs=
X-Gm-Gg: AZFdTZfuyaydVz2MSQDAKdKJLa3TIfS47kGwZyPFoLyeTc9TN4OMIK/oWivfe1QX26L
	kwKME1GRjsykePbYeve3dkQxCckOnfJU8DPpm3Q0s83UgUjI12hWW1Hyvl/lnwnLk1hULCB3V10
	egbwFww2PslGiDGw1DhFRFzmeJKwWHWu2KEcMC4kTnco6eZxTJUtrdneCs+yEcNqU31fuvOXToD
	NVTaVlP2luwlyIIVoJu+7ztm1ePSAs8vNpurZLyIXvwfjJ1Q9ZkquVxka8vnTf1Z+Nd25eMG9p4
	Hj40TLrUwL7/JnAZ6YiOcf1zyXodePermmTApyvdDXzpxypV0RIyIjRdnupHQolX1wLohESDEoR
	Cxg/4iOKUc2nwOeBLDgXmYCo85HaQk1j3utNq8LSWsEdqwppI7w/Qz2E+CvcJu57v/rg=
X-Received: by 2002:ad4:5ce5:0:b0:91f:288:b3dc with SMTP id
 6a1803df08f44-9242393a34fmr54871356d6.11.1797354765446; Tue, 15 Dec 2026
 09:12:45 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
In-Reply-To: <20261213223126.3689016-1-alexei.starovoitov@gmail.com>
From: David Windsor <dwindsor@gmail.com>
Date: Tue, 15 Dec 2026 12:12:33 -0500
X-Gm-Features: Aa3M54qlxvFTp1wn8OZq6G1a-8P9hbYUkYRcUJZqQVgVoE6ADOkgRORbnj4xm6A
Message-ID: <CAEXv5_hC9XTo-yA+EzHK0s4iq0mAsJERZu_fHOZG1=+9AxQ+8Q@mail.gmail.com>
Subject: Re: [PATCH bpf-next 00/22] resolve_btfids: Untag fmod_ret targets
 that are unsafe to skip
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	eddyz87@gmail.com, memxor@gmail.com, a.s.protopopov@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 5:31=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> From: Alexei Starovoitov <ast@kernel.org>
>
> An fmod_ret program can skip a kernel function and return an errno
> instead. Some skips crash the kernel. With this series the verifier
> rejects many of the unsafe programs.
>
> 1. How it works today
>
> With CONFIG_BPF_FMODRET_SCAN, resolve_btfids scans the machine code of
> the kernel. It writes the errnos that a function returns into a BTF tag.
> The verifier reads the tag:
>
>   f() has a tag   ->  a program can return 0 or an errno from the tag
>   f() has no tag  ->  a program cannot attach to f()
>
> Syscalls, security_*() and ALLOW_ERROR_INJECTION() functions do not need
> a tag. This series does not affect them.
>
> 2. The problem
>
> The scan looks only at f(). But some callers do not expect f() to fail:
>
>   cgroup_destroy_root()
>     WARN_ON(rebind_subsystems());  <- a program skips it with -EBUSY
>     cgroup_free_root();            <- frees a root that is still in use
>
> A test can skip a function only if the workload calls it. The workload
> in VMs called 4325 tagged functions, about 20% of all. The test skipped
> them one at a time. 42 skips crashed the kernel and 29 skips hung it.
>
> 3. The fix
>
> Add rules that look at f() and at its callers. The rules remove unsafe
> errnos from the tag. If all errnos of f() are unsafe, the rules remove
> the whole tag ("untag" f). Then a program cannot attach to f():
>
>                          tag before         tag after
>   viommu_probe_device()  -ENODEV, -ENOMEM   -ENOMEM
>   rebind_subsystems()    -EBUSY             no tag, cannot attach
>
> The rules (the patches give the exceptions):
>
>   if                                      remove            patch
>   a caller ignores the result of f()      the tag           4, 10
>   a caller WARNs, BUGs or retries         the tag           6, 10, 17
>   a caller tests for a status errno (1)   that errno        7
>   f() stores to *arg, then returns -EFOO  -EFOO             9
>   f() returns an unsigned type            the tag           11, 17
>   f() returns -EINTR or -EEXIST           these errnos      12
>   f() is in the deny list (183 names)     the tag           13, 22
>   f() has a name like foo_free()          the tag           16
>   f() returns a generic errno (2)         the other errnos  18
>   f() has an fs transaction parameter     the tag           20
>   f() has a writeback parameter           the tag           20
>
>   (1) -ENOENT, -EBUSY, -ENOSPC, -EBADMSG, -ESTALE or -EUCLEAN. The errno
>       reports a fact, such as "no such file". The caller trusts the fact
>       and continues. After a skip the fact can be false.
>   (2) -ENOMEM, -EACCES, -EFAULT or -EINVAL. The tag also keeps -EPERM.
>

Did some testing of this. Interesting case: ima_collect_measurement() is no=
w a
valid fmod_ret target, and if we attach there and return -ENOMEM, IMA stops
measuring all files but still allows reads to succeed.

Do we care? If so, perhaps not allow anything in security/ to use
fmod_ret? Would be an easy way to not have to think about complicated
security decision stacking etc.
