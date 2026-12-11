Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013451;
	b=lh0fejTK20owTirYBceiLJTtWmJUf8kifg3fe7sf36BgOS5jOTITie5nBX9Fx9fk0+kf
	 csfuiwifeARn2/nyl5y+h+k09snwjLSOYUppNE0DxgEunFH9UEDQFlBKg3NJqme7cgS+s
	 CEShUPdZmRZpUa9RFwQ/+y0SPn00f9fj3bZL0ikoJcURjl0X0CofFhwGMTgZyMFTJVyib
	 VE1/zDcfFhsthGql6ZFKZ8C/pHRD6FaNMV2mxd1iLcYPDgtIAMtS9FyeKWerPA5XbQdUA
	 Rytv2227+MXHjaLQVQHoeLqyIxO0CntOGPqGHC9Lr+pqjo2gCqd2Pp30J2pZM+/MUxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
	b=GpdLoT8S1JB1gTBFlmeMllUqGqnPG0n5ZRcJ21wXzsw1img6z5YSc9DJiwRpAKoB/7YK
	 uvZF3RausrIOk59vCgCUW1nmi9CWQdh0v+M8m7fJ7RqebgwEAF2QMdro9twp8dZvJfYw6
	 HdutI4nG+JM0UYb9axpu7eqGxmybAUCUW1DZT6765+65zJ6SvdxYs7KOex12PkH+FRb0g
	 ohZoLBa2Ize9GwoKaSsqzMvsr9II6UUREPWzcC/tsPxdTF25sb1alZiQEQ4gNHqj9cxHa
	 gtQnnyjr9a4oyjpPmdc8wdr/bwhO04i7jA6wLU6IxHYw40PZDEEEEHIF3VYDJS6KseA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61ADE606A692
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61ADE606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UEjFI4dO
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so7496355e9.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:24:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013450; cv=none;
        d=google.com; s=arc-20260327;
        b=LTLmSQqjV11V1wxx7BBhSYsVLbjbAVNpjhqfIY+zPZ1y9vSYZU2F6c1w3mMB0dNvGS
         dkodpm49D+J53CHE4Plwi8+RhOq1CfcP1XhxTU0GFsC7/mO75sIJMdvhKJ5uwlOqFnJS
         B3cTRFBVw1d7o+P0rQiIYPsejeaOX+VtlLweshTlxLO2MPf4Uv+u5KZZt4UHVRay8xov
         xj+oX8Hlj31gubF/s7Kbcq6WWciJQVo7f+XxbLp4mirYQ42D7wBH+bN71+sCnylB3BGz
         A9rVpx7HcYIacI8vt5PpTqIKJaVMzhfFRi0ewYqzbZRxgJOdyO//vFA3HUYscTHh9MFh
         zv5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        fh=bbGJCrLvip9S1T/by3wK7bM58lhY9rLZvQ4F4jBxEig=;
        b=aEKTX39YyJO19jchA5CDqa6dChJmy8c9bUgEBhMXROgVNklYxbbHKm6JvcZDd4++s4
         ZQjj4kTqPgvZMhv56ZVAK4AK3F7tVsOElYUR089cBJazCKD9PZfjX96GXk2eEkBf9lWv
         /7gyIBBG+FJ1+ApiBIVbK730+I8KOLwLcmjYlHcMsqDDUVsFXJMGiuwr1NU/5OiQRcv/
         mjYnBUHluecjaDG/n3D2fzqkk+KKgSZctZyLkNV5vQfdLCovSBM8zEaO0rjKiAXqkKB0
         fPGmrNF389tGS9PhyuDveM/KHLFTKCaDBklnnM26zPFDD7dF6/7HUwcIvAcsdGE/08f1
         XAMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013450; x=1797618250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=UEjFI4dOmpxc0wkKH4aiIC98WN4PjVCBbkMf8zjTlxAX7wIQnaIuUgFjGz97FygRp/
         f5m3NONbezlWXRcUfFt5ZrPkrNEmCf++9epZRJ+2wRVXlIrre9NEFhOGTWXe5URi4+er
         n3+Q7ujcZw/9cVANPITqlzNeiwauWIHGXm2LK/7XTYm9c4j9i1rcUKP3Bics5KrGZI4q
         6xKaXtUkbet40wU+yyoT0/vGeFQXLq3+OLeR2VAovaUX07N1yR8W4JmbidwUidUNOkzQ
         el+lb9CVl8h/wSN3GyQ2bDJzV3b3mY+COkWVj/B5UMB5Dm38fuDym6a6sfBjdojqQc6M
         jXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013450; x=1797618250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0RD46ppMKXA4qclDOETC+IF4oAXihVfs+SvRJABtxA=;
        b=1pUPE1Ux0/dSUkWBwt/6IljTtlZz6G2ue54TmiRTJkY2I1MRS4n2IFtcvsEZZVp1Qv
         CaTChPBJbMHB5qztZFytxaXp9rlduA+zDhZT5i2MeDkfYLOw12mEzIOcEs2wuiaBMCoB
         kDyMBD6nOZnmxY66uJss3Xt0ggv/AumbnI6SrlHgKeFvf1s9+7PbXxaWVyeWyUTqATdt
         PmgGUaQrw5qdZYfLwM825ykCMNFxaniNXhZJN7JhDcDDQVvc00TvMLOSul+gXoS5nm4t
         /TL2uLsb8k8XpIDTRwpw2t/oHWYDaNioWu964O//1r/bqk4WaMLa8wwt2ooLZL0X7gGq
         Q4Vw==
X-Forwarded-Encrypted: i=1; AL+hErHhcgA+egpXKgF7+flZlOGoC/YytHrff+YLCLHksM5emxHB7dBVHqvUGqnplMqgmTxup2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zOu/BPJPgQBsrARTNafBAXoBMg8Yk9znA2r3weCKBLBc7eWx7
	RVC7qz61ghTqycPM73agX+b8KnMT8K09YmCCpschJ0OgnZTdsXHEBO2osLApHRS/goKdqNnavBs
	aFgSSSbckC0nlsD8qDjyXWxvBPaMzqEI=
X-Gm-Gg: AZFdTZdXPArrePkMhseO/Zmlm8KJhY3XJ6MuQanRYNiV3GJRZoxNtqoe5tl/Cd5rHW9
	Wpc1ijeRh3Z5JmwbxcKsSg2L0AjWqOKweNRsekZ0mnEacZRVUnvIg1ErI6kwywLldyjCwK78br7
	y5mKYzi5QyEyjWzj5JmWOfgDsb4IGkCKExNkn6bkXvh9emHY25z93rcWKaHTMVwCLY5Uv6IFujV
	kVSHS7TySSG4TOIZWUaxOseuNQC0WgaKfqaZ4ZhnKheMaGQjlTNL8VWgCkO665/SjhNEsRHzllK
	SdwVSmhErf+pTKiakxBEKmlNEg/oc4MigS8Uh9hoBL2SMKBhsVEoxpDzCXu/WAysEak5WN2X4iF
	ACygeKEjmPzoN+TWOBve4BalHnRvWkVv0HPUXvKnPn/Sn30tEDyJaylp59X4VJcbwnQvqjkqSo/
	5wPzBngXxn2h4+BnlmB1dw9mMfM0xE+46pMaBQlWc=
X-Received: by 2002:a05:600c:e548:10b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc279c5d34mr49221935e9.1.1797013449296; Fri, 11 Dec 2026
 10:24:09 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com>
 <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
In-Reply-To: <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:23:58 -0800
X-Gm-Features: Aa3M54pWX4OkEKbadh8JtyyLOCxabT0tB4F0K5q5Bm9PmU0ByLwffAl9_VPXOCA
Message-ID: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Andrii Nakryiko <andrii@kernel.org>, 
	Arnd Bergmann <arnd@arndb.de>, Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis <emil@etsalapatis.com>, 
	Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:23=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:14 PM Andrii Nakryiko <andrii.nakryiko@gmail.c=
om> wrote:
> >> Let's put the VARs into .BTF.inline instead.
> >
> > two different data sets for two different use cases, is it really a
> > good idea to lump them together? I'm trying to understand what's the
> > really disadvantage to separate vmlinux.global set of BTFs, and I
> > don't see much. why not?
>
> In my mind BTF for inline and for globals is for user space debuggers
> or in case of inline for libbpf re: Jiri's series.
>
> The kernel doesn't use them.
> So I don't buy size concern of combining two together.
> 2Mbyte or 13Mbyte mmaped is the same thing for user space.

I agree about kernel doesn't use it, but I think it's two different
use cases. Inlines (and any extras we'll include later on), is mostly
for tracers/profilers. Global variables might be useful, but certainly
isn't something that is assumed to be understood by tracers today, it
seems.

Seems like Omar and Stephen would really benefit from having ability
to have global variables embedded, while keeping much larger "tracing
extras" BTF separately, so that's just another vote for a separation.

But I do agree that maybe we should generalize vmlinux.inlines into
vmlinux.extras or something, so the naming makes more sense.

>
> Also if we start forking such inline vs global now it won't scale.
> resolve_btfid, sysfs, build system even packaing would need
> to be aware of such things.
> Then CI test matrix and kconfig multipliers
> I'd rather rename vmlinux.inline to .extra of whatever name
> and keep adding all future things to it.
>

+1 on rename and keeping proliferation of vmlinux.X to a minimum, but
some unbundling might be necessary and ok, perhaps?..

>
> >> Also drop DATASECs. kallsyms has the addresses.
> >> Without the offsets there is nothing to dedup, nothing overlaps, and
> >> kallsyms can stay where it is.
> >
> > for static globals name is not unique, so having offset/address would
> > allow to disambiguate them, no?
>
> idead of encoding file/CU in BTF makes sense to me.
>
> I mainly didn't like datasec because of dedup special cases.
> If you feel dedup concerns are overblown, then sure.

tbh, I haven't looked at the code and what extra complexity was added,
but I think we should start with what representation makes the most
sense, and then deal with implementation complexities. so let's settle
the former, and then we'll deal with the latter

>
> but vmlinux.global, vmlinux.macros (I'd love if we could store
> #defines into BTF somehow), and all other future BTF extensions
> for debugging and for userspace should go into one.
>
