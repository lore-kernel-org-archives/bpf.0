Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886410;
	b=u1i9LtKTaNzXkmy6aoVc2y4DUmzgh77nyQF9J7RjJkNo0M3AvGrOOh2FGtRyhycyxuxz
	 2qfntDZtwFsh2z9kQ8qAUsVKIvkdABoLwnFGL48rGVdZYfa3/dnT3Ualw4kQFKP+5AY+t
	 eWoePZjUvVR8Q2TFjr9mk4Lt+bzQVHxir7y/8CKPZxQwm/WGGfYykO5GyKPyEmJV1LOoy
	 mXfje7YK6KCOpZgRCAwO4+8L0lBBWiY4y8Szn4e0MWjswww2/8/zWIxT8QPbBaUzkN5FR
	 3U6Hq0uUbmExQTXX89YVmSBMyLWXPy08BpJnBS3QLSw7vPgYXBuoMibSnG63CH0xPXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886410;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=axSaEEN5nurSSRrxLNkwd6WuRC5vXxU6YVCw/CmG5so=;
	b=iyfaO+W+KK9a4h1n0sttoShWOmUCTKmPyl9k/ihlBLjvm2y9OrDgRHplBVdNY4DS2UsE
	 BKzhzfOxdfsoU7KlJLIji7WFrLHuxl8hn5i0MyPaQr4RfV3nRuQ2Hc2HRzSLe7QjfGh1k
	 iAUoXowIymRhb+jgexFKdhVJIdTQw4gR9fzTQqu5lf38JSdITr/Po5LoYD1Fcpig814Ln
	 N1YybGpJwED+IAY41MY8TKbttfC9IUPsd883TfDod4Ndzs9lXbuEzlJNTeuVnL+ugc/kE
	 7edoKDtR1vX13f5wC5Z0nkhrcXjx7OiV/GdyaiBbspR5VhpDkpupuMtcPqFBjIgl06w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACglhknp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8262B606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 20:53:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACglhknp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 262081F000D9;
	Mon, 21 Dec 2026 20:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797886410;
	bh=axSaEEN5nurSSRrxLNkwd6WuRC5vXxU6YVCw/CmG5so=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ACglhknpFJRTWyYxFHE2BOJLJIvPKZJylGPpxNC7DvfmPg4DrmCJPBf08CKtS7BU2
	 PRdkKcHTIit5e5wx7iY/oIp3ZZBbJqWnst2z8nLDA1/w49uSbg9CQsPUGdwckZ9dbH
	 BMdk00bpdiDbCD8FADmkZ6dmRG7QxGpIeM54TNySUbmBnI1dk4G4xc6PLSwWUf32Wy
	 oPzPGO9am3Nm0gIap1rsUfZAmrf783zvPaxSpCg7v+9LHQgmNANZQ6hqVhBbLgAVV2
	 +eIUnnnV10pyHioHgeVwhDA0uLoVp1+P/LAWJAtXBl5afDS8hzbHjPJgx4CyWp1g8y
	 BTNJmqJR5SU6Q==
Message-ID: <6121ccb7-ab66-4e06-b9ad-67620ea2a822@kernel.org>
Date: Mon, 21 Dec 2026 20:53:26 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCHv2 bpf-next 0/6] bpf: Extend BTF_KIND_LOC_PARAM address
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Jiri Olsa <jolsa@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org, Martin KaFai Lau <martin.lau@linux.dev>,
 Eduard Zingerman <eddyz87@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Quentin Monnet <qmo@kernel.org>
References: <20261216114153.1076562-1-jolsa@kernel.org>
 <add875e8-1169-401b-8705-762c72f1492a@kernel.org>
 <DNQOV6WVQH5C.1ATNJCO9OP4I9@gmail.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <DNQOV6WVQH5C.1ATNJCO9OP4I9@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 8:21 PM, Alexei Starovoitov wrote:
> On Mon, Dec 21, 2026 at 02:40 AM Alan Maguire <almagui@kernel.org> wrote:
>> Thanks Jiri! The changes look good and pass CI, so I think all we need is a
>> sync from the libbpf tree containing both
>>
>> 217877670ea6 ("libbpf: Do not merge FUNCs of split BTF into base BTF")
>>
>> (for Anton's work on dedup supporting fmod_ret) and
>>
>> 278ccb158101 ("libbpf: Make flags a parameter of btf__add_loc_param_opts")
>>
>> Andrii, would you be able to do this whenever you get a chance? Thanks!
> 
> I think anyone can do the sync.
> send a PR to libbpf on github?

ah that's great, I filed

https://github.com/libbpf/libbpf/pull/1010

Thanks!
