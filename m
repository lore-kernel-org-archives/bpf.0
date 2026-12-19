Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697245;
	b=QvUHO6AUGZW9hQO1snIwE7UGHy5+Xrv23QY2xQHtB8ZUBSp7AY3/IhxInzVJl9JP/jaU
	 YanxKMvBpFtn4c0CKRXLvg90m8dTwy6a85oPf3Iiiw7UjKNj200ItDEZtqc48ntjgbRv7
	 YA/2KWYpnlhsNfyG356hWWdM0xPVgui5GjLXZKHXKxzFjciULbZEj8w2OPo+zZwhmFBH/
	 eAtS8HeAq/NIqDyXmlk+JGPTsfs6kXFh1nfpHBXR+KbrD3kCubMsmIzCIYeWtPx2Z8mMp
	 DOD10WQ/vXEwF+dk88EP/CIOAojWlFNpYYB5Sv/q3eWBYFkzJn9hhH3M5MYoL2W6HTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697245;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=h5Vo1wOb8yrH1h+C5CrSY276d2q+vPF6pAOyfTWTx6M=;
	b=4Hb9kstrkY9rl+TGZgCPsH/NCeOy0m+PCG6JMAnMP78qXjLi0oIYnsqGRvnSAImm1Q9U
	 N0dgmcsnMz530yCAqRrhMeAMJ8eKjaOem0EsMoXkW3S6JsdzgKDsetEbwqyS9ZKshQEJJ
	 NWldKQBdbHpsgw6wWU+Ct+wuzQNz1yb082HzaKQMSteHCqrMJ9R2+Yc7QmrGwG+t0sBz6
	 QsbmHmHrO9HYbEpShzl6qi8UmoHxHARQb0kWl/TN6EZs0RmpHiBoRtcJkxOcrGCwEosnz
	 /l4h9bz8LXSpZU6QjJW1THof9r+akCRl/taMQvJL2NS//yVaN1Gkg0hgqQihQUk7B0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=NTh1Qafc;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50A5606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 16:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A50A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=NTh1Qafc
DKIM2-Signature:  i=1; m=1; t=1797697242;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:T7LUbS9fn7WSs8uBsm8jTdXpn+QI
   Ii0q1iImMuKlwC21YndPp7tAqBnHQZKdjvIpDrhkbfZIdSds4QY24hR9dJA++qQheYZdWYbi4yL
   g3ASAJePiG9+j/S17RGT3Jw1lsrAfSm0JLbjQYAczR6+FaC17jjetYiP6Irlh3gmyCQjEqc/q4C
   Y5MbA2gYygNXQfr6wpXFmASBEmNs/tTQtbxUzdSybbTOtYMLKtMWHW31zlsUcTgN0PFT1evNDBI
   xk9zv5gVLD2+tDTjnjSPt9SDeWwrHfCFwaIOadT3KccFGVQPA+n9+pnc4mxGJuZ/78zaWOrAsNP
   bsO+zoYkTmbYZw==;
Message-Instance:  m=1;
 h=sha256:
   B3ZlcVM3hbOFf4aHLIDWqq85j1kL3FFCf20ZVZ7sLDs=:
   h5Vo1wOb8yrH1h+C5CrSY276d2q+vPF6pAOyfTWTx6M=,
  sha512:
   Js+Upxjxi4dlRClh6HI4kdHzUK2DJtbHC5XHqi2NuCtXHJ94ZXix6M5Na3BTjUd1GL8In/2PUWNwqoThdFoRtA==:
   cAt9kqgIvPQcooswovhk484NczctFgmnl9LoOipGT4UlmD5woYfNgroI+xVcqhEvyXD/6G+llYQzdhhni/VcGA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797697195; x=1798301995; i=deller@gmx.de;
	bh=h5Vo1wOb8yrH1h+C5CrSY276d2q+vPF6pAOyfTWTx6M=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=NTh1QafclY4oKCqSDxUOlzNbkITrC9ig8Wrdkee4mt2xmMb9X8IRMYlLKJ1+KWp7
	 ZfaWlXnNYjuYn0T7aLe1U08FBUZxLmIjgNB/3m3rfOonPwjFH4/vzj5IpJLXeFtOf
	 hTIToJtIZKDMPZAzYyW8x/VbEujXjwvEOVv0tMk/UeXwmEwa3HqAvJK4YUadIJaJz
	 BPv+BxVvKN06bhaGCv4HzpJ6wEyMP4gBXzwqzrCIlDekvtk8n1w0z4WScy8SC0ka/
	 Blw0RRd8Y6Ig5s99RKrdpBDVWFT92FSJTfwh4tvBniMiyEA9zY3Pg9U4LgGBPbDyb
	 xWJVqYi2+YrTup7TtQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1M8ygY-1xhiJw2mgw-00DWMA; Sat, 19
 Dec 2026 17:19:54 +0100
Message-ID: <0bc95cb4-3894-439f-a03a-e5363a9173eb@gmx.de>
Date: Sat, 19 Dec 2026 17:19:46 +0100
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
Subject: Re: [PATCH bpf-next v7 1/2] bpf: Size the tail call frame when
 selecting the runtime
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, langston@galois.com,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org, Martin KaFai Lau <martin.lau@linux.dev>,
 Song Liu <song@kernel.org>, Yonghong Song <yonghong.song@linux.dev>,
 Jiri Olsa <jolsa@kernel.org>, Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 linux-parisc@vger.kernel.org, Langston Barrett <langston.barrett@gmail.com>
References: <20261218212936.2353958-1-langston@galois.com>
 <20261218212936.2353958-2-langston@galois.com>
 <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com>
 <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de>
 <DNOUCWVHB52M.320X6PB6RACIG@gmail.com>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <DNOUCWVHB52M.320X6PB6RACIG@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:JfNCS9C7BNj9MNUl7yVL6i7xI193vQDKg4xj/uGgmf83Cn0Ak82
 A+oUL3KK3iTIYRgx24jUPnY+abiORVLKu6W++MU7ulFEyZa+n4ZpY3NmCIyc4IvXXFsBwp9
 +Yx4UkAbykPvDAtGlySfCV6UmSoxznrF5BJahj2GLjfzM67oi3L/ax9KsNP+ZBaJsvXR5EB
 T5sODbc1l6t3kvnk2Td2w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:VYpQJL3EHkw=;s/x79S0lF6AWv5YDHjk2A54ALN+
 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

On 12/19/26 17:14, Alexei Starovoitov wrote:
> On Sat Dec 19, 2026 at 4:25 AM PST, Helge Deller wrote:
>> On 12/19/26 05:56, Alexei Starovoitov wrote:
>>> On Fri, Dec 18, 2026 at 01:29 PM Langston Barrett <langston@galois.com=
> wrote:
>>>> This affects kernels built with the interpreter, i.e. with
>>>> CONFIG_BPF_JIT_ALWAYS_ON=3Dn, when net.core.bpf_jit_enable=3D0, when =
the
>>>> JIT fails, or on architectures without a JIT, and kernels using the
>>>> x86_32, arm32 or sparc64 JIT. Loading the programs generally requires
>>>
>>> Applied patch 1. Thanks.
>>>
>>> I bet you did zero testing on powerpc
>>
>> I think patch #2 was for parisc, not powerpc?
>>
>>> and just send AI slop as-is. Pls don't do it next time.
>>
>> Alexei, instead of dropping such a patch, I'd prefer if you (or the aut=
hor)
>> let the maintainers of the architectures know and ask what to do with s=
uch patches.
>> As a maintainer of a "niche" architecture (parisc), I'm happy if other =
developers include
>> patch proposals for "my" platform, since I can't oversee all areas of t=
he kernel.
>> In this case, I'm really happy to give feedback or do testing if necess=
ary.
>> All I need is how or what I should test.
>> On the first sight, Barrets's patch itself could be OK.
>=20
> you did zero testing on the patch and insist on people to take your AI s=
lop?
> Don't send any more bpf patches then. They will be auto rejected.

Huh? I did not send any patch.
Can you please read again what I wrote?

Helge
