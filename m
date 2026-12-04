Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354711;
	b=UtnjVByWg9huM7uYwN4+ihUDLlZpfCxYlHmBiPyNXjx3+4nSXvx8Zfy/dZO29d1kgKXl
	 gZpv/EWUQXUD77mTM+5FMGB0SOtl59WWT3FKUqiX5lzpxdZTE5O4GzZI/kinxXcC6iIHa
	 8eJME4dNDQyGTBH5Q9wv3leV00vnfBVTrvggAJn9KO+UKO4e7Skcy85n2Glc0yfXdLjit
	 ceWdbJ3E2bOktw1HmO3GJcsueXh3MXpeNbYWfbCsJJZ5t3SYO/3PUXUZs31ZirKRmruT0
	 f1uj8qPyCHvkyViljBeU2drQJtrf8u+7LKmYElcLTNTK9RMiKHV3DneVHM0FcnBYnsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
	b=GM8s8HlTWuD//ITm8u2jmFFSlhUVUn8L0ZPMwA2VqJwS7v7xWPOswh/YK9ZpwO2KxUCl
	 IZIykvZ9xqUhOMoNZeEqg5XOZTEwzMkXXDG1kGMK8ZOX/fBZSXfK0K91IoOWgaAJVdmDZ
	 CljKe9m3BB9RiJr08xHF/pwtc73wUn9YvDGKKc8/MiSh+/ffBjCXrH3e4ZV2K2goc9aZw
	 NYoZBBZfGZo/VcRLOHHSj0ksrwUKhG+dgMNjwcHcsD1scflSwt//SvWLy44nRSKIaAz+z
	 7FnqDRQhNRYxEQD07EBqdFmu0MENK3fyEDYXFfXlyk9g1a0SDi/TkbycW1zsfEka+6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+qzw5HL;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79CAE606A689
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 03:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79CAE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+qzw5HL
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8b66d1a08ccso374530b3a.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 19:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354711; x=1796959511; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
        b=R+qzw5HL/PxLNTNcpDjD8C22ePw0IM6sTnIo66Qwx18uObrMAYgq1q1ezolrlNPAkX
         UovB1Vzey6t6E7iZKUz2WJVwFSHTdu+3hGzeY3jUQ28e0bsrVETI/PupuKxycLtwNnqf
         C6+Sqd2q74J++0ixMZvmWH6sC5Fuxmq2zbLr4tCgPhxNkrbSyW5hr0IIsNFVjqj96ft8
         JbmJ7uKGccA19Iu4o0Ax9ouAoJikqiJNR1DTwSsCJ8AYQI26lDXi3fzq8D6HY+sAyfCD
         uc4hWoaOm38Pd3ZGg4f/cEnZoPspoZre9Il4QnWTOHAXpgQh44CO6ABm45lxxfHBsP/T
         ALyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354711; x=1796959511;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAXBwdJN3runhbzAiftzaykJt1rTkifEBe0aoBh6i38=;
        b=OaiVRN/tYyqemiVXMysvxqKOlRIpBEFghg9GqyNBYxClFoHXdi5P+NmGIWVxIjyPNa
         iE1/WHNtVUDJkn9F6mPLfe43FjJncLRP6X3wgTim9GxSvK5a4Q1jDl/OH3DWUMLdSm80
         Nb13+ysL2EgeuNx5fVD/5YHEw7pzOOWQpA7uVfdUJZbjy/ojtOFc3iUAqf/Y+mkJPbeu
         6cCl3KCBDiV9u2vFbOa5Ok1Tm0GlAT5nhCwfEldUXmiV+XGgfoJAV3h6TiRzMY7OU6CP
         xpWiBXq6TZ4u83+d7KiJhyitXiHhTh6Idn1/nRxJ8e03QuOe7LHUwt9k3xerPWRewr2B
         Hppw==
X-Forwarded-Encrypted: i=1; AL+hErHhl807HU9g+dusG7Av51GgjYf8j2FweuKsklHs28OuruyfKkbJW0rJ2HKVyp4tEpBOTpc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NZa39NMqJlkcgvuMXtqU6w5KBTqcSwCAJVbbsrTGxPTLgWwmB
	kFMq5p0nbM4cFf/6erChuY8X/X4Ji47TbthqGMv/uZ3xXNUA8sj4q086
X-Gm-Gg: AZFdTZfQNojU5SAZw63IHiTTGP6/SDi8sQkEOPrm0MM8Pg1xL4ItXqnLl0szd04p1bO
	oSUb12dZXBpsIYFQpsm65MrvvUUgEBDjYiyIEC+qF3bJ69DbjNVqUHlXLVxFLqmy0qTDpJ8M71Y
	kOoXZppT//to9oY4zI91k7UFrgyLN9YK9UYm3uDSveyF1mHuTLXkSKfagLxl4Ueu0BS4iZNev2j
	BcJe20YFwH6c3LhC0J4sPN7NfmmzKOvSZBimVivd9HKNRlLyThzwQGbncyoq4d3fipeO0+lsb7J
	+/2xKOcErbH32q1PH4LTVFpoJY5Rgvvitu/HqD/IyXJ34+jGW3lmGmpdiNfIp3yLSbux5ysPwtt
	nC6yrqabaFIU5RGLEwqXsyPj02CIfM+TEHGu5ICZe1FSMGobb5oV1cjs26u/6Xkbj1x3oe0e9yC
	9sNclb4baZjcj7YJBBOJcc0a3NLjQ3/4l4dPM1x23SPx/K2VrEG5ZBcuC/91Vqyb8Z52WSWR7Ut
	SVnnssxnSOBhUkezTTpfQl7b8cdi/ITguYvLBEub6SJTwx7KOMFTZh32nhFYHKcymQTFSiHU0rC
	G3xB27jp3qpxWhr4M+lHde1h28OlEp/8Kh1TIqhgsDWu4vkIVSKxou9r6SHxjrY+L1QCaltkPID
	iEMX/Fyev4OpnUSZtXPexjRBy7Kl+UGlrfw==
X-Received: by 2002:a05:6a00:4aca:b0:893:8a6:3801 with SMTP id d2e1a72fcca58-8de2cc49c50mr731042b3a.24.1796354710404;
        Thu, 03 Dec 2026 19:25:10 -0800 (PST)
Received: from localhost ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm568677b3a.31.2026.12.03.19.25.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:25:10 -0800 (PST)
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
Date: Fri, 04 Dec 2026 03:25:09 +0000
Message-Id: <DNBMLKXS06SC.77S9LNUVAOAP@gmail.com>
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Ben Gardon" <bgardon@google.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Michal Hocko" <mhocko@kernel.org>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Roman Gushchin"
 <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>, "JP Kobryn"
 <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou"
 <zhouchuyi@bytedance.com>, "Yafang Shao" <laoar.shao@gmail.com>,
 <benbwgardon@gmail.com>, <bpf@vger.kernel.org>, <linux-mm@kvack.org>,
 <cgroups@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261202210415.517651-1-bgardon@google.com>
 <DNAPERZSY84G.2RL1GJAU48RG9@gmail.com>
 <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>
In-Reply-To: <CANgfPd9sWf=mGENbBR=UQ8QhDYrR4Th2msezS3g0sL04O0mRng@mail.gmail.com>

On Thu Dec 3, 2026 at 6:16 PM UTC, Ben Gardon wrote:
> On Wed, Dec 2, 2026 at 5:24=E2=80=AFPM Alexei Starovoitov
> <alexei.starovoitov@gmail.com> wrote:
>>
>> On Wed, Dec 02, 2026 at 01:03 PM Ben Gardon <bgardon@google.com> wrote:
>> > - Patch 11: A systemd-oomd style BPF OOM policy example and selftest.
>>
>> In v3 we agreed on a production ready policy that users can enable
>> without clang and kernel sources. Roman agreed in for v4:
>> https://lore.kernel.org/bpf/87zf5x1tqx.fsf@linux.dev/
>> but this v4 still doesn't have it.
>
> Ah, my apologies, I missed the commitment to the policy being ready to
> load without clang or src. If the systemd-oomd example is acceptable
> for that purpose, I will figure out how to make it easily loadable.
>
> Otherwise, the first application of the policy we have at Google is
> proactively terminating processes at a global free memory watermark,
> above the OOM threshold. We use this to prevent low priority batch
> jobs from affecting other jobs. If that would be preferable, I can
> include that instead of the systemd-oomd implementation and make it
> auto-loadable.
>
> Please let me know which you prefer and, if you prefer systemd oomd,
> any feedback on it.

Not familiar with google one, so which ever is more generic is better.
