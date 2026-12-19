Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696883;
	b=OF3T/JxS0ZT/c9AUFGmSlu6mQ9umPD2bVzFHOpVNY99fPx+ZcfHWSUCWvTB5kkNJS6wy
	 kTEDzSzrSCoGRI/gb2nH2O3EmCzHK9EHV9b1LdWl+B8IeFlbRXDCD/3fYx5WnBORzn8wG
	 2fcjYWSg7fP+6NbmK6+fqch4oH7VXKjHzGJso7/qqyKyvgAbUI76A7swC4Ycq3Uma9lSR
	 AbbhV/Jvkukqv6Dal3f6y2q7C7FinVOsU4w9/sYNiIx7+TvFf4w+xOwjp778lC75IuvPN
	 PrSS48BtcQUvEBXl4cW6P+T1DcvN9FfQKq8/J6GMu2GB6Wwr4qMAB8x0zg5IEJAK19A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:From:
	 To:Cc:X-Mailer:References:In-Reply-To;
	bh=Y51Su9cxdhwl1vfLtsPFrRjraE4qMNXYnTNK/+zCSpI=;
	b=3C1derJ2VhQF5hbPHlYzqA9slFcBAzmFV6kWVF7D8qcKaFX6O4C5Y0ZaaetO63RdL3XK
	 qloilrsdLAcWcoX0S3ozjSAharK+wajP5yD70tBiKGhG4ns4IrYRV7hBT2bEPK1nS7qSO
	 hffjsUBpDaY7+tK5IEnmzgXApmE58ChctARPPwbeOLeB7j4GlmJBAEMqk6UsyGGczWKPG
	 FhdQxxRj+OEF8YyyY69b4B9BFL3BIN/QLAabdOdYRcdTocC54RrVWGb/Ccn01avFq94MI
	 e910dMDon0vvLw94Qm4ihvEmzJB2nQctjNI+jzIpTdaKxE7aRe0eMmpxk3kXqj2RF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+mQhLJH;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C23606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 16:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5C23606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+mQhLJH
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9a35cdd70d1so45134241.0
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 08:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797696882; x=1798301682; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y51Su9cxdhwl1vfLtsPFrRjraE4qMNXYnTNK/+zCSpI=;
        b=s+mQhLJHYY+arnz1KOv8gsAFm+yIbrGigcn9koyk6VqrSQ+DB0rZdHhchpbV80U/g5
         f30jH4SD1wpL8xPkXEidx4G1H6MlDMu5ZilZq3wnxmIjayyL6f5IkgWvf/z2hfFbfmo+
         PZTQfuOA8Uzq5I7SbqH1T7vnEZkjJH/i25l1smYoqQ4RcifjedL9smYXdz0aM8tbFtXz
         CvAXjSrhuke1NrUXvh4rPNfY5sSlK+UTsNvJIfmq9cvyVf4tBOL3cgocJ3ICFPym6Epj
         l0tfDhyxkuNrrijwWinAPkdw0jzo8sICyKKGEuz5/6cBstb64Sj9uICBy1+AtHBIs4Pq
         SExw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797696882; x=1798301682;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y51Su9cxdhwl1vfLtsPFrRjraE4qMNXYnTNK/+zCSpI=;
        b=OFB2WW+lC305qIGRNp/gydHeji32yopAAh6Y42JWKdfzi9U+4MJANAfhRR0JSr/WLq
         xI097U/i2vb81cL4lfBlAjBSdBAh6Z7vcx4z28YzXeQTyDIQEgiKvlJgYG/Z1M496l7/
         AQ5tzo/J3zikrBfXMRj3ikDkMrPLSmPjZYpsuPGNme56ZtSzvUvClh1MrZiGGFowO2eB
         SMVdSrvdd+Al7soG74m+0hhbRNJjb54dP7f4a2+OhS2eXh4zlGdSvHc0/XEBNq3iA6MB
         54XJhApCtJkWPu/xFKSz8t5FYczpT1IlqilQVsX/TXfJklZxGKZmEsorSEDPRqbLts/R
         IObQ==
X-Gm-Message-State: AB4q+uEAfBZ+RhDdmFrF/Fm33OL4seAeyFdJRb2yS2Aozcro8PMTVXNG
	zzWznXv25e7jJHExnv/ObHMtFZfeR5pwP87Fltjh9o9OmDsN/Xgky7/1
X-Gm-Gg: AZFdTZc5cEc8y4MH1Ww/AB5wNQOBc+q5712lxrsW2H8nM0+KJwkyxlyTKwTMWWkTXEq
	8dDpnMRPyYvZw2rZfboduMFRt33tMTp+ifEIW4J9N6EP3yx4xeCYtYhgFK3bz/ha+EheaMiZ9Ne
	vVy4tfdLhkY4eY504IBEXVP6oL0uf+1H9uguvkyraUPsVVwkWbF4v7OsHnVbDSJS3Yx7lDH7JwL
	6MduXLo93mU2nHGFvyHXP+Qu+jwGkI+wa0zdqNIUDjUsl6TYLFqV0qEsB+DD9XmG3vjIpBvcJLF
	i2g0atxDwC8nTkl2iFpevPfw84MZomw98HjktPGHUtbnbwyiT0oFAZcvpLsJkSLYtdapm3MXi1K
	5sVLb2wflDsdfoMxtv+afvAIFQCm3M2ro69XyXBDp4si1eKiqURN0uXuhWDITiRW0ofpuZh/5F6
	SZUxf3+Q8DuosVEsljt7jLOg9ymCAYqjpKmmjGROXR47+QL6/zfmbStbWagHz5/X7tyJ2lLodSB
	JH/H3UIVLS6BUloa0fh5HsS/NAk7LXhF7xTCWditixOF3lVbJ9UER7iht8FpQipDm0f/eEYVGg8
	d3KTFU5uu8wlQ2F74l7ed/+QMyfrrO6KaHiB7JKqdbTbavutQUro512SF3cHfm6AVuxgaCIYqa3
	NYb6qn6rIGjZS1ehFTwj2l+8MfWC61Nj3qMROOBEhOSsLB6jRSM1cx4Y=
X-Received: by 2002:a05:6122:17a1:b0:5f1:c887:a547 with SMTP id 71dfb90a1353d-5f1d8959813mr668204e0c.6.1797696881716;
        Sat, 19 Dec 2026 08:14:41 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50fe5sm474781e0c.2.2026.12.19.08.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:14:41 -0800 (PST)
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
Date: Sat, 19 Dec 2026 08:14:38 -0800
Message-Id: <DNOUCWVHB52M.320X6PB6RACIG@gmail.com>
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when
 selecting the runtime
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Helge Deller" <deller@gmx.de>, <langston@galois.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: <bpf@vger.kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Maciej Fijalkowski"
 <maciej.fijalkowski@intel.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, <linux-parisc@vger.kernel.org>,
 "Langston Barrett" <langston.barrett@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261218212936.2353958-1-langston@galois.com>
 <20261218212936.2353958-2-langston@galois.com>
 <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com>
 <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de>
In-Reply-To: <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de>

On Sat Dec 19, 2026 at 4:25 AM PST, Helge Deller wrote:
> On 12/19/26 05:56, Alexei Starovoitov wrote:
>> On Fri, Dec 18, 2026 at 01:29 PM Langston Barrett <langston@galois.com> =
wrote:
>>> This affects kernels built with the interpreter, i.e. with
>>> CONFIG_BPF_JIT_ALWAYS_ON=3Dn, when net.core.bpf_jit_enable=3D0, when th=
e
>>> JIT fails, or on architectures without a JIT, and kernels using the
>>> x86_32, arm32 or sparc64 JIT. Loading the programs generally requires
>>=20
>> Applied patch 1. Thanks.
>>=20
>> I bet you did zero testing on powerpc=20
>
> I think patch #2 was for parisc, not powerpc?
>
>> and just send AI slop as-is. Pls don't do it next time.
>
> Alexei, instead of dropping such a patch, I'd prefer if you (or the autho=
r)
> let the maintainers of the architectures know and ask what to do with suc=
h patches.
> As a maintainer of a "niche" architecture (parisc), I'm happy if other de=
velopers include
> patch proposals for "my" platform, since I can't oversee all areas of the=
 kernel.
> In this case, I'm really happy to give feedback or do testing if necessar=
y.
> All I need is how or what I should test.
> On the first sight, Barrets's patch itself could be OK.

you did zero testing on the patch and insist on people to take your AI slop=
?
Don't send any more bpf patches then. They will be auto rejected.


