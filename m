Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528676;
	b=Z8YgvMzFJ+VDmTGRCXg7UG9tZLYyD4NhBPleKCsBEoppbFk3MjK5zcCQbfcMycCT0xoi
	 9xrOW/CFDkS0qsX2XMVoQFhpfWFaBvDnVKFeStYQ13qoVjMhglYfeqSruUgErgpOx155N
	 54sAEmjfrCHk+wI0J0wvpWHw5sQx2d2F1kDTNSj2hAj5F1W0j1hZohX6k6L6N15ocXRne
	 jBfdh10toJT5rrcWiN4qIGE3ePFwNtxw9aVlxRahCUm5VjcSH+18PflBmE59/o6Lk3BUF
	 yChdJtWkHaYs32krH2ueGjJ4ycRUhediP3+YGP7y0Zc9EKLX464J/LG4ywjhC8GDBJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
	b=DM6+WWFMlT07jrFqzhPgcZd3LgAQH0uuQJweitxezqFfE0F2JfsrwZ+6tnqGBIn4n16H
	 nYQwNVPszmpNqNGNl7ON/ajAhIgpk47lC2EbC/gZn5bCTT+kNm4G5jEkkiupC0m7YzpeM
	 R93ny6ttPVGXe/j9FLOhJAPO7+mXjbx77OkWJO2CxycVaS5Ba4rtHANoCJ58+VrEQsw+s
	 xhEXEYEH4DsFswEXJ+Q+NgfaMlZGcYWir7wiAmjgSHvHKwW1e9ardpYXqdKZSTEEc7a6T
	 2eVdZHk1wx9jnx/Tz/NUlr2FEdiFcTovQi29mrd5H82+eKCi1MM5cKCM5aTev9ZXdpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63274606A699
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 17:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63274606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoCJVjth
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5198302d38so178112566b.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 09:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528675; cv=none;
        d=google.com; s=arc-20260327;
        b=nqhfkcjNpNG3UIKDkHHaczVEf/lbG6IShdcR9XzIjutwci2hmJeTGZM6MlXKx95hnP
         L3fzQ+GZAaSkH61jPzbC4LLz0tJl7cBdefQqEeB5TiQ0LlVgjGI20VhCBjdztKJJuRGw
         3w1I1FaDwn9DNtjKvQDVy7wiuUhiweBNpsgJ+VSPGuMo1BCpWcIU/rOuXC4Xw1gTbhZF
         QVGKP/9e+7oVtjBhWIg6zZfIvHnXPrIxrRgkqac0w0jWpbL20OsXU3uSYOw7YeR85gQn
         wfL6ru8Xsfb7gcWAn9krnWfFjghn+nbyckbQ/grgbK39EnuTXQXh5r6Yi2CbC4eW+WvW
         4bug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        fh=qiGoDavZkxGQ1x+Nu7WNsWZ8Axzek1/U5Iy6MEHZOBU=;
        b=NWJv6eyW1hh4bWwLxnv2f0qWjS5O/1y89CrpnEY3DRsBYSG1HNgu8dKpmYk5mbwFdy
         VslMhPbfVAmk9Q7TkP5bk2L8uDEiC9f4spKFPTI1Y2UXhYbhpS/q35y117RQxzW2saLc
         M0PAI5yYepk2qvPcb7/ca8roHvnhDdIKq3+J+Di3jte7ZEx/Q8ujERfNRNNxRab8UgsM
         6jYHClYestbcgkdcEYj9nvAXhWH8sN5vG+lAwTB0XSxCeRVnIh4SZOEpEMFwx0Q56VHU
         fZYWXxQcIn4Yxiq9+yrHss0zyRwiZakEaThK5c2oWDBgaAxuG8cE+UYaCb4/7XiHOWSE
         iOkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797528675; x=1798133475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=aoCJVjth0aRjRB/KNE0rrh5sQQqMc4Cje1w4+vybNHP6T33FCLGL2PUmInlhIb4H8D
         hptcbWlNxAzE8Z/CaWPyPmwUCc8NSitEvC8k+HUV9Vxc1h2k+BKc9HuC+zoVq42TNJCN
         B27gb68Ac2RuRWYwiPwyVmhRitmKGyCYTDe0AEPH5MTWW27LVjLpvvNGZ1IvlHi/Vohn
         q/skAdBm/qHfZQ2FkrUTMiEMPVrATy8N+22d675iiS+LKTYIQuaqE7X3uhW0uqmYxgHX
         4lxnwL2K2c8a3CXKnx/TDZWX9Av8WZsqxr7W7/Y6Er0h5r5YX2vb5xPVk7LfvEsjv98h
         VQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528675; x=1798133475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uub2/sByDTyi9QidMpZQAFmijsW/tLD6cWUaCvmqzMI=;
        b=s80dizg4VhtZlXAvgh0O27yUHbkpoisDtCJVvmX3Ymlt4M/dxXAlxtab4b0oUge3Oa
         pGcvVem/fVcGUB5O1NgBVzcvKVMWWclqme0xWWBulkGBg/7Dknc6nrdBnrNVLrR7Tozb
         S8vzGhrUu0P1DeVVEokGLbse5PwotjDf1wrDYVlh605lidukDmeNlZc31qU6ACRyXRRd
         B890/p8OMp0FGNFUHjLrxZfMmWRiLAvsttDGVCIHdARD88zqGf9NWZCQi28JQTa/D5Y5
         rlkl/nweEj7Y1KlEeU3z2278W7CzzH7iqg5cnt23FAdNMutWbazpzZ5s6GYh/fR/2HJN
         R84Q==
X-Forwarded-Encrypted: i=1; AL+hErED75rH56p5nB8wViT9eYlVarkpfEhKBC69ICxJMK8hOtWp7hGiEF3FmBGwM4+YqalFPWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdJ05xpP1IpSzqpKUK1yC0IJER5fmmU8dQnlNuiMuJ1L1BUAsP
	FpKUWebjxiP9otHgKLs73oppMjBikgvtFXdDntOrJK1UnPzwhGhQoR2HWk9DdkQKO1aA/xtPfQb
	/wsZa2TBTohngLyPe1KlE3h7luRw7XO+I84QmrAvb
X-Gm-Gg: AZFdTZeWmBN7J0HWya0SQcaQkThvYeWucM9lLtHcVi+BKDSUDnHeARtlPGZTNA+cNKS
	TahQFEVdDSqrHo4DrZnwOPMxz9NUV/uUhcdQxneUV2EpFFq6wa5+yYDQkuH7Dt39uD0UpmJn1y3
	N1I06SzKrs9L3GbU3Y3cGhZHLi1wWK2UJLQvlSaDrx1UwVe7X3vtx9PeBYgk6X6VWmcDZ0Hojuj
	7tPXnt9udMh+8Us2RS/5hSdpUKd5Zn706YOgMZBoQngp4cBjlUEakU8+0q+nEJBDKegyUFJVbZZ
	hHnpYag2HQVukZ6IwxJo4FPazNTDJiy97XadqECrUFq7sfm1cHiGcmuDlYv4jfG3iOnayD5cumb
	gVusL89Xzmsbev+f/SJoAixfU90zj2ufwoF56UiIYjscgY7z0HSoZfacKuyjmChVUA5/By13mus
	we9XdiufG9zw6l
X-Received: by 2002:a17:907:3f9b:b0:c55:8918:ef26 with SMTP id
 a640c23a62f3a-c56a375b3c9mr187453466b.36.1797528674005; Thu, 17 Dec 2026
 09:31:14 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com>
 <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner> <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
In-Reply-To: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
From: Samuel Wu <wusamuel@google.com>
Date: Thu, 17 Dec 2026 09:31:02 -0800
X-Gm-Features: Aa3M54o3g6DF4GvVrw2E5FnHAiw6ydfxfp_fhsxOUdOQMZh0hhl9mnYaFdQxXJM
Message-ID: <CAG2KctpD8h8vZjAhQ8SiQ9eMXJvxTjN435d2GhrP-0oMvtt6GQ@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>, Christian Brauner <brauner@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	John Fastabend <john.fastabend@gmail.com>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:27=E2=80=AFAM Andrii Nakryiko
<andrii.nakryiko@gmail.com> wrote:
>
> On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel=
.org> wrote:
[...]
> >
> > Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> > I'll take them through the vfs tree. The rest can go via bpf-next once
> > the kernel side is in mainline.
>
> yeah, works for me, thanks!

Hi Christian,

Friendly ping- I split and rebased patches 1-8 onto vfs-7.5.procfs in
v5 here (includes patch 7 since selftests/proc includes
tools/include/uapi/linux/fs.h):

https://lore.kernel.org/all/20261211013215.2443888-10-wusamuel@google.com/

Thanks!
Sam
