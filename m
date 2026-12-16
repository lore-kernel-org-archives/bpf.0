Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397223;
	b=X7l+pT1P7/l8qeZD1uIVEqGL1VEfVS4vMkIMIHf2TZ/i9s8d94JdBauHsWXbDjNaqe3I
	 EaB/xnsG38bd0R8UVeEjPp1QyhaqqhIU5EYLSk9EROVqQnah8FYnKnUjLntVWBItg9WSa
	 CQMB3N5jcjsd8+8LO7CdPfPodLYRt2/IVb1EObwlLrFi+I36eWsRlhHR674vCES9XQmU9
	 VwPYpeLbHPTf/R7oK5Cdjp4icF53mEq8evpdZRmod2AtcH+4vJ//vs5Ey8RZiepyKf1tv
	 +PD4q7HwGtAs/yt3l1B1GyeWPuAjeK17t9zzSuuiJyu8f4umQVgsEEvyuZZTBAxp/dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Subject:From:To:Cc:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
	b=uRO1Asj6vp3zyamajUEy35Za/KqtkucvxZPXZ6W+Tp3kHxXDNAZwj0xSGkhSdVtkuAbi
	 lS8zWamfQJngQBSoAi6/9SAPd5ZB2Fo/HyKysq9AnaeeMG0fBxIduTX2iiwy76Xuo88yT
	 tiPe8xa8v5by42cJQxh8OEvUFgJGEtSA4/pPRgtg+thPXCKNUkzJELnZaK4Qf1WLHTlAy
	 C3gon9w/Jejm7a0b8vhnNhnWInA7ZCqHTaoyGZt+ZL0bxXgPYCBMvKM9ZOraTVWakapuA
	 aZHnurSLEO92TQqPat7NhQ9QhhYsrPZcqboyQkjYuda67hqk+yTdVkmO6v3t8wbqOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUbPvW22;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BB2606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56BB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NUbPvW22
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-992f6d8cb51so301720241.3
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 21:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797397222; x=1798002022; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=NUbPvW22IxdFgopmJaR6WEYzYCcwRUs70LzID7fm5olIomPSW6gSHix1AIEMfnFQTO
         DylW2xvdFFzy3nPUHZ1bTKByKbUqAdTlIkmyksqZZOEp17l5e87CUITe7H9MmGbBgE1C
         eDLumWYEUKASycY2xWBsG388H4ngdhHDNgWFCFM/MkR8BTs2zYdG0bH2Tp8aMZwtCvMF
         CowQ0303oTHzOBnjohbRJWwHIPdo05z8XFP8HQgQqqBgdkKe3Ua5jFbmLyye14JS5xpP
         L84zYqXZU+j196WWCw+RuDccf1SHgPzgMONN528mGJ2a5gsbfZZL3njRm8DKWHW2526G
         pnlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797397222; x=1798002022;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9MhlHHl/ZUflDJhQoLVzQ2KYt9uxN8FXmLgBL3+esCc=;
        b=RrhZC1akO3YO+q+zcfzBXqx6QUlzBV9xwK3vsrFh3ocFm5p+LeFelKQDsVXu6ubpqr
         2ZhAJJOW4N6A/EtNIbKxRrr4bxyDObgTf3x29UD/gmr8s2QxZOfFmVvjkL+V36B0dDZz
         3XPXNLE6GCahGrYGEKldLv/lA4joqY3nhKhI0PhUfTGosG1k8N15SqTQ2jTv+O1L0xuD
         Q+AxD24fpp8E55JJTdAJFjnmIOAYjO5/ewfu/3jFL5HtpkvG/mM1KgEj48Gu4/8VAGJo
         OrNkNrlkl0XHbo3mvYfcA5cVc61uD9L2cl0LFWC+TJESAoWCJ4XbioI5ZPbNxljInp/i
         a2LQ==
X-Gm-Message-State: AB4q+uF082geipu+Ih3znDPK4WCAozwQT9NwaQPO0G0kXSp4tlEkODFS
	vs0DZLNzi9n92QSPeMSJDlY8cmdgU0V3RtSA2YhrvNa0dw1xMsw/AYAz
X-Gm-Gg: AZFdTZfjuD0sNJIqGCQEwiNr1qc6kYnFB6fgcuMVfz23yupk/UUQAAzcjuQp7rtciaw
	YXRIRNGZnJj6RgwamYnKCeZ2WXoc90oXcxLC07WtSybZHc6tj0BQsAkqpVx+rCgicKrkYy2qqZU
	+kDaF62kYlJqk32pnetG4yO5EZKkbUdu/xV0rVMWmqgM7MiXKDQRYsEmGhmKZBomuHFX/hyMcUQ
	CpD3yCsPiWxd071cuq3SSDH3mno8bxm/U/JP2A3n0CI58XFGzWymh8x5dfWGoYHHTDqu7sJqN7K
	GS2IePvI3WCmA8qHLIT6/+eu/WazsdLFRWR6gHdu4D75qwQEFaadO6dbowM+URlKRV77uuSoTlr
	VzGBCCPtXsMq4HI258um4v/sKC3zfM/pN+bi2xPWArQCfpdSHuEgQE0Zio79b83IBwBAJlMalKn
	6b9EPaimY3Oy3TF2/uf1Xc3QNRrT8rvAV10sADEVlVgP8AGfPS3pjyTr0CueYpAImy5rRVd5254
	DI8xSyfncE3fq0oRBR67hjWdnsRqh6AJNpcnQFgmq9JnA//zauWvvAPxL8UmzxehIrshVS1PT1b
	7Eu/GVkl14YKyJnhG5UDhLd8wcH0NpeYVzAScK3gagl91eg6NcTl/XTP361Fgo+6JPGU+IrOZWr
	zArT57LDN+fLenlv9v2SuCvY4RVRdLBfilSrItqabUQvpb2hh0Sx08EK5
X-Received: by 2002:a05:6122:3113:b0:5f0:3ce7:832d with SMTP id 71dfb90a1353d-5f1adcef952mr361969e0c.22.1797397217841;
        Tue, 15 Dec 2026 21:00:17 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1ab0e5c5dsm519517e0c.6.2026.12.15.21.00.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:00:16 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 20:59:15 -0800
Message-Id: <DNLW468JDIFA.1WY25HFR76SKA@gmail.com>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, "Andrii Nakryiko"
 <andrii.nakryiko@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-arch@vger.kernel.org>,
 <linux-debuggers@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-kbuild@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-modules@vger.kernel.org>, "Aaron
 Tomlin" <atomlin@atomlin.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel Gomez"
 <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Jonathan
 Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Shuah Khan" <skhan@linuxfoundation.org>,
 "Song Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Tony Ambardar" <tony.ambardar@gmail.com>
In-Reply-To: <8733ry3tz5.fsf@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com> <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com> <875wwz4oxu.fsf@oracle.com> <DNII7QHCS1SP.3BDHHU8GJL9WX@gmail.com> <8733ry3tz5.fsf@oracle.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 15, 2026 at 05:16 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> That sounds good to me. To sum up what I'll do for v2:
> - Put globals into main BTF, with a boolean Kconfig default n.
> - Drop DATASEC from the main BTF.

All makes sense to me.
Just double checking that you're not removing
.data..percpu DATASEC.
Only dropping your new DATASEC.

Send it to the list asap. The merge window is days away.
