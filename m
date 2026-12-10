Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870129;
	b=OJOYQK+qalEfRDTHwU92fC9C1vwGuHxEv2zVtmdXNCiDyPnmO1N47uHQHR8hwTIqAf0z
	 MV7xyteQTmXKs330mnbBkbgi9+KWD+WNsYyDuCZXcAj6dVR4xdORPRK6nju/QUoPKyTC9
	 at+UNQcBIWf7OF4cT2SATwwIy1eF0SLbeQrVY2zKP2jsty2F0ck5db0vfH9onmDQsf147
	 rCRIC6bVRg4a/wqrotUocCQCpyKXq+nmqP08CnxSOFgGVx5i4Ig/AmOfj2/fQXvMzV3yJ
	 72sZlCFBmaNL5taEKlyPqgJU5SuL+vzBFNiJYeoa1kwwXbWgxsgdcuYA8yepOX2hmfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=ipU5Be+W46OYQnZrb0GvMw9Wfrp9sDY2n4+FzSkJ570=;
	b=3NZ5Co6iGpzkr3UuMVMQTpLXLIVqujA3i8pNECaKSLZR++WjwuDE76YvCMm75F/MswyG
	 M6Ak1vPJEK3iUylb3103OdXX9Alb2cHf+MN3V/yr2h5ADTkMwrll5EGQVPh+++fEYRc8n
	 MDcjZnZnouPXJ2OASZ+vefUuVrSemQXgg1BbIE1/L1ozLuCqL/poJhgF15JQhvWiyKUpk
	 UiO+mMxldn48ibEtOAj+mPc2KQFfQOyGeW4hZaSip2UdI5gn882mArHt3+Qw8LtaXNEhA
	 2hPzrO341me2keUIhVivSdvMSrSutd97l1021nFi8k1qgM40ZDOw81U93edMwsnOlOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jK+QpUYC;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3ACE606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 02:35:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3ACE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jK+QpUYC
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f07a960666so14093295ad.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 18:35:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796870128; x=1797474928; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ipU5Be+W46OYQnZrb0GvMw9Wfrp9sDY2n4+FzSkJ570=;
        b=jK+QpUYC6HGau+2jFJp/vD/1VfSb6utuazVqS66cYURKX4gmmv+l5jU3Er4KZ1+UVz
         js7/lfglGxv0sTV2mb4bGMAZPytmEtNHBNvhga9rEmB8habnW0SM4vPRu93d2vJ81R7F
         PZOjsJhkmiyYlfyhZw5F6g2sBl8RCy1yaTw/vqv/F7Gh53SfgXBeuTO7NithR5Qxd0LK
         8iXU8MhgIpQoeHAww87jHtGo5myO4aYv5T2BbTUhp/13jjmGxfDpp4k+MpKSIeSRKTfk
         V8b3OpE6ISL+txerZdMKiKtJanAjOP0KMusrqJiqb7B7M7oK7fYuuPflP/3xVVELT6sc
         XVAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870128; x=1797474928;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ipU5Be+W46OYQnZrb0GvMw9Wfrp9sDY2n4+FzSkJ570=;
        b=arJ9Aty2I12gtrI7LO11Lg1SDvkclNYP0hyFUolMGkbBZqBlcU+957TVDWzRfCD8EW
         dQmSRJsm2X94p/fkL6pPzvpSZ7kC0FKjWZg9kJc0EH0HBkjdO4XXOsPIIAOLJ7R04I2a
         JJIRlBDCfMkwAhlGlpW13FsX/zt/wfyfntSRtMjdko3vb2LvIpN5+xw0rMpRguHrzOMW
         vrkeuzUqy/6fhQPrCkLoIWvDXzMg7E+VMNYla/K6uPPZLG+86VDbYdGq6zLva3qKTKPO
         j26Uf7a05CO+1QfgQUX5ZeWLlpgRwCjEDNyoF/GBMQDgYnZ8FRAbU0YR7TopXadQ/MJP
         S37g==
X-Forwarded-Encrypted: i=1; AL+hErFDxzW7DB6Pqfr+ST/BMxIKHu7dhnULfjgYoOxUW9n7eqCLOwJX3S/Yey4OkusFWLogwWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFd/GEvK91kQhxqnRaaQB6G5BlHc5L5SsBi3sDFuA4ecMkxUhSk
	5kp4RPBF7FnL9FNYHo20jc1Lmj+D9V7lCdEYILdgWUWPeFcKIFnIT8e1
X-Gm-Gg: AZFdTZcFvgRjc1Q4L9Y3ep2XbKS9zNTwr7URU1fa9ZmgUS6JFQVf4LjoXQVbaQG2ijT
	lpEyoqUuRHZ+n39X23PD32VdkT8liL2fubii4oCon4+iDybDKCSS8FI+32eHDzQjn4zl7z++dzb
	rvlECcQZe0J27sLumqnnzEp7uvDiOOpnwNZ+jnUa6fMY8lyzI5YpigRSOK4eZ0cZ+r0WmRTxn5M
	Q++L1MiZbTJLO21hrJwHQUCcnES83Ws/dAAIyvj0xme4VLisG8geOLtlEXPQaOoqF4P2SKX+nvB
	OkDIZayFCW6rr3AukzrSC7ENoRDcOTS6CitYHLv/H/2V+n2l7Wf0AW3mz8XZriCQukwCv9ZRVCC
	vDsrPqIiCeQ9raIsgmA/2gamvmtJciDcx4jHnI3G2tR8r7LiA1VpZVzRXPk8u3hJnhnxvmAjFMl
	e9d5CluPgodq20w87Ns9AAjXHg5pqiJyrER5+mIpJQ1GbAI7aNayZSsmZK54mWepHeC3QICLa0A
	lCaOaWz3MVOZswN8QBXh/skIW7uDHdAE5I04YCLb8atEtrOFw6ag7b1H5eQoUb0zYJPq6qxaOVi
	q9zMBilmUyTT8IkwxB6NJCPcB6CmrjnMLFqD6N4hXn1j1KctLCKYCL56vJGO9d9MvK7OIlMkOSX
	vSYAmj26RF/ZqcwL2bRxpYqjsJ9Ozyy6sy3U=
X-Received: by 2002:a17:90a:2ce4:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b86f3c1854mr3875219a91.49.1796870127771;
        Wed, 09 Dec 2026 18:35:27 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747456c8sm2535177a12.23.2026.12.09.18.35.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:35:27 -0800 (PST)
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
Date: Thu, 10 Dec 2026 02:35:26 +0000
Message-Id: <DNGPASIDQT7N.3MROT4Q5GP8LP@gmail.com>
Subject: Re: [PATCH bpf-next v3 3/6] libbpf: Resolve kfunc variants by
 prototype
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>, "Eduard Zingerman"
 <eddyz87@gmail.com>
Cc: "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Alan
 Maguire" <alan.maguire@oracle.com>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Jiri Olsa" <jolsa@kernel.org>, "Song Liu"
 <song@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <sched-ext@lists.linux.dev>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261124224811.16134-1-ihor.solodrai@linux.dev>
 <20261124224811.16134-4-ihor.solodrai@linux.dev>
 <a5ece3a1e01d2557b4b39fc89670df677e4f3b0f.camel@gmail.com>
 <fe08250b-fd33-4bca-91de-f5307da63e01@linux.dev>
 <040361ba259c6910bcb6c5d598e88bfd7433d874.camel@gmail.com>
 <CAEf4BzZL+uGuvnEvHXLGW0=Nscknc9YH046_EV_Udu__P-gnag@mail.gmail.com>
In-Reply-To: <CAEf4BzZL+uGuvnEvHXLGW0=Nscknc9YH046_EV_Udu__P-gnag@mail.gmail.com>

On Wed Dec 9, 2026 at 10:45 PM UTC, Andrii Nakryiko wrote:
> On Wed, Dec 9, 2026 at 8:53=E2=80=AFAM Eduard Zingerman <eddyz87@gmail.co=
m> wrote:
>>
>> On Thu, 2026-12-03 at 21:51 -0700, Ihor Solodrai wrote:
>>
>> ...
>>
>> >                                           kfuncs  objects  kernels
>> >    kernel types before v6.11                  15       43  v6.1-v6.10
>> >      BPF selftests                            15       39
>> >      bpfjailer, libbpf-rs, bpf-tutorial        5        4
>> >    stacked ___v2___compat names                3       46  v7.2, bpf-n=
ext
>> >      tools/ and selftests/sched_ext            2       28
>> >      scx repo                                  3       18
>> >    bpf_cpumask_populate()                      1        3  v6.18, v7.2
>> >      BPF selftests                             1        3
>>
>> Selftests are irrelevant in this context, the question is about
>> programs in a wild. With selftests filtered out:
>>
>>                                            kfuncs  objects  kernels
>>     kernel types before v6.11                   5        4  v6.1-v6.10
>>       bpfjailer, libbpf-rs, bpf-tutorial        5        4
>>     stacked ___v2___compat names                3       46  v7.2, bpf-ne=
xt
>>       tools/ and selftests/sched_ext            2       28
>>       scx repo                                  3       18
>>
>> 6.11 was released two years ago. We can follow-up with bpfjailer
>> internally, I don't think there are many external users.
>> The scx breakage was agreed upon with scx folks.
>>
>> My preference would be to avoid accumulating name resolution rules if
>> that can be avoided.
>>
>> Alexei, Andrii, what do you think about statistics above?
>
> yep, scx change was expected and agreed upon with Tejun back when we
> were discussing this feature, I don't think we should be working
> around scx.
>
> Generally speaking, we expect to have valid definitions of kfuncs
> coming from recent enough vmlinux.h, so I think we should keep it
> simple and not do any extra backwards-compat work arounds.
>
> I'd go with the proposal as is, and fix bpfjailer and others with
> pre-6.11 kfunc definitions

Ok. Fine by me.

