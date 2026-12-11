Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014617;
	b=zV7vy4hllQgeP7wAErCgiHMgS/uc0Y3QRhpa3xZNIjyb0fDFCmsEke+vDqoM68m4igvz
	 5/XZEkB4nmTCV2n2RJgyoMxLfqaiq7hCV/4mQ+iK+f0JI5p6212SppeYY0pItFsfrWReM
	 Pqp409r0snvbEP+PpsmNIH0MEoETWaIdGVWW8oOIthxP/AKrTa2CQ+q3lKeTavrkLCosh
	 1pv06OK8IO5UJvy+q8JYOvbP0KESRAwYC3WT4Yt7GfTTprnuZ4GU+FG7vomGKeyBsr88P
	 DOMO6vq0p2GtWefE56emdajtJrXh4F6p2WSH041dZQg8pUIjEdofxWAsyvFYAJq9aUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
	b=viEwGbMPDyaijWe7lctV9RmOyHRQZLxXd7p3pBrd8of7ErY/biNt2cKyQ84mkLw3Ea3Q
	 gr0YXo1zdBQJyDJbtSkr3YP97guU0pMTgvnyt88EtDkiN31Nx8CLz5xQg94QctQ3p6doA
	 i4yWdRI1MiUBuGhi1aYsMlN065ODi6idYZk8OgN8beiSlksKH5VNK36V/s26zMmrsZEKO
	 kkWWk0x2P7jnwOofZuJf+K70oCu8y6yu56bJVt8FzRQJtdDmL7byOTcfYcqMcJyQM4bK+
	 /R+3yLKM2SNfQwD2GRHa0Nn8sBb//mfa8kDxbRYIlFbSeNzliZ1Xfqf9sOG7dXSHffQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B53A8606A689
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 18:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B53A8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7d2bf046ceaso743359137.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 10:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014616; x=1797619416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=lqPm1e1dWYdAHT93V0CcvZjnTgS6J44qtp7ctZ+ZWGWrV65k3KqKLePiHXRSha/8uw
         UZ6IsBbVeF1eI2Vs3vdchceSvCtwGjpWzgBHFjBIt+MVTF4BKdw7cb2jeRuDpC02/EsM
         CuuROQyvtuZWGntZqyE7xdfhonqhLUegiSZKbtTlczgCBPblEjCbX9Xn3ULxK80mrQW5
         Zmmi0QyFcWmcAezP2QyiT+P4LBRMsebTz3Vqfb1a9kTbNqWCgRW90IcnSQNfbfsYlKRj
         7mszKz//ONBUO1dHHjKANb16v4pzzZfY+zXwGVLK6fRVH8hbDxHdZOhL6dzirCPDM3DD
         In1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014616; x=1797619416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=f9KyysOCwzz5n12SyLjHAaYYse/zaev7SZn6AXqgYmJFmTBzyca6gYXONet4pAC3Mv
         E3olmzXmRhnEeJdKr1tANEakOrydzGK6l8yWzkPZQwpHQhXbxCdXpHYp6SSUF6BBFrS8
         tYbouK803n5MMuK5FrSWbeFn00pql+4kxCb8UQPDpJLQVN+GxJ+1v2N5M9XacpY4b7Jp
         duzqHAINnn5DzIihRDzYhVRO8G6OCYufmT2z8a/4G896ysvBP+zAsiAQNoGHPzsxVpQb
         +aePXG7MbdHuPLzncd4a+qB8ZKPH76Kyvn8+Djoc2FlQzBmwFRaccxbcoJWqkrfYiLKz
         saCw==
X-Forwarded-Encrypted: i=1; AL+hErHP3OhNVEBnbZUnrYgb2xXnyrJmZtthXhvUvtN/YUOPCAzozjPQA05gfiWqPb/858Z4LZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFoN5ghajD7VHuTKil3EcNnfkEwkWBC/n7WV+KSeps1Tieri1T
	fqvt20m2j+9bO36NMxRs9W3sBzv1UXz6wpBr/U6l5yCH5t2dVpoYK+uF
X-Gm-Gg: AZFdTZeWw9SXX7FizJY1DWHFeWxOFIN4nmu1RCLax7PL15ecB1zE9iqJiloN44/1lYh
	5Xt6LDizQMlbxCLU+V5te/HyjRUQwally4Q7Jxmwlw5Owwjf7d2knCdITZOZ+qcfN7o7sDvSng7
	eDJxWCI+hds8sFHO3miujTZqJ0PrS0gwEb/FbVgMgvJTKaz1mPanMdywKXfHWcgz7axATAeGRM3
	WRKF/8lmXLxbEgve5M794uEcatNNSVj/sLlHLzVsvrND3dCFOFDcrWaFpAvBJRD68oJR+tVdlPd
	7HpoTlFY2vxrWgVF+VNjqX7FOrVTwmvEt4q5WFxGMMoU/zWZ8QfwEoxzBjXZA/IsnwHqxvINoPF
	q4lg59A7oZz6NtvY3DtVQ8d/5a9grCt7XxuhQODkz8sRHZgYXZtnSBc4NApG5b2k+BomYyFyT5g
	jPTgrYr1rT6NZS0vsK7tQrhsU1M57pDqGINXqhqWu3qhzDx3c1w3N/QlPNCHt+mdFmLmBUWRJYR
	jlqOS+JviVR8A5pFmROQtBrwofretx0BbRkqTvK+VXDBOjM/gFqUpQkIlboPIzzYPPExcVWlijx
	+ve5ca4DKEegVroKFQgTksS2mhGyZTn1yxfCxiN02OrN4jSW6YDkd0INbibcmzM34GUtptf4wee
	3RZrBLo5IS0LZODEBB/5y2v2gQ6dNHMUfaw==
X-Received: by 2002:a05:6102:4414:b0:7db:276f:bfe1 with SMTP id ada2fe7eead31-7db732960d6mr2983403137.26.1797014615386;
        Fri, 11 Dec 2026 10:43:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d148762sm1314599241.1.2026.12.11.10.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:43:34 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:43:33 -0800
Message-Id: <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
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

On Fri, Dec 11, 2026 at 10:23 AM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
> Seems like Omar and Stephen would really benefit from having ability
> to have global variables embedded, while keeping much larger "tracing
> extras" BTF separately, so that's just another vote for a separation.

I see. so the main use case is to keep global vars in vmcore memory.
Fine, but then there is no need for separate .ko, ELF section
and sysfs file.
Just add them to base BTF under bool kconfig?
bpf progs will be able to use them via typed __ksym.
That would be a plus.

If we go with separate ko then it can still be one 12M ko
with global and inlines and kdump service will load it
at boot.
I'd think for drgn run in kdump the inline func info will also
be useful to stack traces at least.

