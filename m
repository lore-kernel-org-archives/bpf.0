Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578896;
	b=WBC0Q18eTamYxwccCBFWw3pJ9RIjOO5bJbi+JBLb2tADxiM4TK8vX4ERBku7bfvSu5T3
	 GrxcIG52YaF80NJWW4E/Od5dIMgFkWFdUGGxVFbn/d0Kz2xhpoD1SR0pZvtse9D8V5bre
	 al0xCHDEr6Qdmu4FYY99VZPBEl08ylhPP8HD0mZlgJsznbwVJPieRophkpvsF+4sRO2pe
	 KTuTeVJjkt39muf18NRWQBwRqIf2E3uhdx8Fk6zSxXTDeOyScOakj9py8CJPyL55arPkI
	 lhXl7cBEgRyfah3zw6FTzaHTLPCieN/fZHtXNSEoZfJ02qaHjb8bYxqHIiPZg5Je1iA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gjC2/0biWbBArj6TYMau5so0wTqhnRQFCZK+RoGfCR4=;
	b=H6jlEM1SRXUyMHZszx4xwyHdYtUqhS+XMeaZCXllXbEuJWfGIdDEVuiyxHq8XZh0m19m
	 gxuOc+E4BfM7yN4QJnkduaT/QsSgma88+Pe/0HdbRh0dsgbtXa5eEaH+2kG+npElIqvmu
	 p4Q4G4wLHlcAl6nLQVWcPICWJhPeIGzR1Kmogwxc4JtV/Dir4QsJf576q5oEoqRaE8btV
	 dZQAUi9wEI4OdpCGM8ivnALYS3twgGQfq13GmgphCKxhWLLzQw52Cdgjl8GCuyDJfAePv
	 GMzP9JV8Lk9zJQTAfxn2/umC4CELCbz38+qbU5oMLjJIgROmNH+0vKhNNm57BQrwUnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SAQ0P/SC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C12C606A31F
	for <bpf@vger.kernel.org>; Sun,  6 Dec 2026 17:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C12C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SAQ0P/SC
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2e9ae391a05so16787335ad.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 09:41:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796578895; cv=none;
        d=google.com; s=arc-20260327;
        b=X3X+/DlepE0vwBzHYYiP71fWIoveEMmY5jaaJTA7VYtWRdz+p7CJt4B5+BlLcF8ljB
         7/WZsyZwOOZzRWBuBppg/nUFbEGBwkLGrgSeK5VVZZajzBqjHFGdYoe50uiQGq/uerHR
         e4ELE6w/5PAd3DUYfeZMpGao7ddivH2dPK1U6mq3VvR0OoSnxGWLeWLjypkX8LS8X+3M
         7eQsx9ZI/B4M6u+DSpgiwX/WQwJlI+oJBMlwfQKQ8lGA6Jb6wvZuyNt9qam7flI7i4Id
         ut2MdkxmDN/zar33KaZrTUmUrMGLnHeV5yv2gX8+TX2HYAkID+ffGPNeZg55gdaFfk+Y
         vteg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gjC2/0biWbBArj6TYMau5so0wTqhnRQFCZK+RoGfCR4=;
        fh=9CwzfrB8CptFFTsjCcGz2VFEl69lxgMhoo4mTFzwjZw=;
        b=YSC94TkExVY5JUSOBDpjp7nawVKKVzRvMG2fzLALgWLnD9saOuHogTTfRT3Fr4G6RL
         AP7cuZLEnq6vXZSm0wBt5tsrlBAQSZcTrj/mf5+ZRsqRBxqtq0bvE+YYAjcPpQnwnpba
         OF/BjDKMr0h9diHmlHsHdttvcCfQ/ywxlIJa4sM0a8G+bZ0C/F/y16p59oVgNFN8zTGF
         0a7BHDObI85/R331hDNMBYanYbhU2iTaJE2ni4TSlciG16sNmA4H8GBwIEfw6+3stt/S
         1SJ3YcVUgpOhz2dUSr7RlZR3U8r+9tdIvh4sOnaSIe2CoUZtJqH97GOoWRaP9B9zWGhE
         J3pA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796578895; x=1797183695; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gjC2/0biWbBArj6TYMau5so0wTqhnRQFCZK+RoGfCR4=;
        b=SAQ0P/SC7qVSt9YH3hFZ4COZrjeLDWwQJrc2SqmIyOX5SJEJcdY8mqJELMnQOMAQWB
         5qMtcHCDszOSmgNHFqvjvKtv3f+B/Thi9hLud0RaMU0KGsy9b2zTcmU47AcaX33ikFua
         iRWaHT/MpgYN2UCwSBzklmD7LV7swnBglToXl0tYDwzYX2nNuBEzcbI7IOgPr8DUmPB1
         ns6LzloQgnaLYRSyFh/asORZcDLWNsVkB/hEplBNBh4PJhl2ndZwDk5A5CPXdHqBzQVB
         szC84dVDRy0fFp/Y367cqiN0SOjRCpm9VTM0zCNLo4E6ygh01Z4aiJM0AvieFwNn3PkG
         +7cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796578895; x=1797183695;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gjC2/0biWbBArj6TYMau5so0wTqhnRQFCZK+RoGfCR4=;
        b=Knts5JJUa5GxPelU/jR5ejDw+FZ6p3aXDag3vUV+f4LjMaOuqznEHOUFqSw9lTSMtv
         3+LqDGcR2IoTltqRkGaZYjlPkmwyi6fnyMsO+na55l9RrJkvkM3uLA9m9n3rC4ks0KqX
         5yrOA5NonSS3JnW5//3nu0JdEwMXGIRFKIcilMXmYxvUnyZroDgNxNx2RJaZENTwZ552
         X9X5MJLlNR0klMSWAQN+UC6dRzTGyBfXKqG+GZEcBzgNMoucBtL9S7GlPIKT1yBskhfF
         gR82XgjkCU/DsbZ/QbQ15AukUQXEtpXwvo19FtQiSS370Vys1lZKB1rnC5KC611iV0vv
         f7Mw==
X-Forwarded-Encrypted: i=1; AL+hErGRLtjvzEhYOLjNA3viEj+dOWWbeeSCDTffeS5ir9at5TAvvFY/qoTR0eV7OvsB8QKOXwo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/9CZztx9ImFVkU18rSLqwBCV0yerkT3atr6YCqLE4gZToTTRzj
	REdgoJlevB8BXPpLcVlwZshMFPCbBXZfMq2N42ZnnO7AykQg0Tu7WH9KujJVWhQ3pz7V3KgWGB3
	AAcbWkt/D0KIt0UYaA+5IBfh3k4gG8RA=
X-Gm-Gg: AZFdTZe3sHThYzrBeHl5uqKwASKjeyfko6lLAkdNrrytw0fgMgjcKOyt8jGVEOSbe3h
	pMpVT9qQqI0FTWjEsZQqMK9wsQIehFH2Rgi4RtKgZeCqvaf9me3Ayu6HcLYgO06xCgDqT2FmU8h
	QdHWQOxYRjv+AeL+1EjDH5PWXJjCqAnXWcRgt+JALju1li2MExnA/1wka3gwu0IqNAVa5eH3TXR
	WFApO+EzwmvZCJKcjQCZQEc+p6UG9ZUxY94CpoaMe8igyCAz6NDIPHEgxzs9RJ7kyhUD5q3fAFt
	5o56O78OmcWCOxplChzorsgj/Hw0DGne7DNCxzSAtvi/tJwFBklRU3FMOJw5TLtgPJz3013xIWg
	3P1Nu3yicG7NZISibFvqYESE+1p1fj+evTGLnTVKH3SJc9+262hBxiYJEtEBDtL26RcTKR7BZvf
	OfyPmbNWsEhL4exIfd8cOK
X-Received: by 2002:a17:903:b87:b0:2ef:e8c6:ebaa with SMTP id
 d9443c01a7336-2f1ba24e8a3mr59994275ad.12.1796578894778; Sun, 06 Dec 2026
 09:41:34 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125004911.3937193-1-tweek@google.com> <179652060664.2428268.17171719411523418801.git-patchwork-notify@kernel.org>
In-Reply-To: <179652060664.2428268.17171719411523418801.git-patchwork-notify@kernel.org>
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Date: Sun, 6 Dec 2026 09:41:22 -0800
X-Gm-Features: Aa3M54rM6uQjH-MKoXwSP36dfPQgUgwJkdlCVxsfF28qLooe6Zu_EAoJWBU6Mhs
Message-ID: <CAADnVQLXP1zXHRtTvHz6uGg52VUftGT5y01f8yrACx5ydL6rLw@mail.gmail.com>
Subject: Re: [PATCH bpf 0/3] bpftool: Reject non-autoload programs for light skeletons
To: patchwork-bot+netdevbpf@kernel.org
Cc: Quentin Monnet <qmo@kernel.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Shuah Khan <shuah@kernel.org>, Leon Hwang <leon.hwang@linux.dev>, 
	bpf <bpf@vger.kernel.org>, 
	"open list:KERNEL SELFTEST FRAMEWORK" <linux-kselftest@vger.kernel.org>, Martin KaFai Lau <martin.lau@linux.dev>, 
	Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Siddharth Nayyar <sidnayyar@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 5:30=E2=80=AFPM <patchwork-bot+netdevbpf@kernel.org>=
 wrote:
>
> Hello:
>
> This series was applied to bpf/bpf-next.git (master)
> by Alexei Starovoitov <ast@kernel.org>:
>
> On Wed, 25 Nov 2026 11:49:08 +1100 you wrote:
> > When generating a light skeleton (bpftool gen skeleton -L),
> > bpf_object__load() skips non-autoload programs (e.g. SEC("?...")), but
> > bpftool still emits struct bpf_prog_desc and link fields for all
> > programs. This causes the loader program to store subsequent program FD=
s
> > into preceding struct fields and leave trailing prog_fd fields
> > unpopulated (0).
> >
> > [...]
>
> Here is the summary with links:
>   - [bpf,1/3] selftests/bpf: Move verifier failure tests out of test_glob=
al_percpu_data
>     https://git.kernel.org/bpf/bpf-next/c/ffdbdc1d9f34
>   - [bpf,2/3] bpftool: Reject non-autoload programs for light skeletons
>     https://git.kernel.org/bpf/bpf-next/c/1b1048d8af5e
>   - [bpf,3/3] selftests/bpf: Test non-autoload rejection in light skeleto=
ns
>     https://git.kernel.org/bpf/bpf-next/c/79c87fa4527b

I reverted this set.
The patches are not correct anymore and conflict with struct-ops lskel.
