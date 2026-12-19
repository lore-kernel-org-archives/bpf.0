Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797683180;
	b=GdObhoAZLZWfjc8fdRixLBNr60hA/Ann4SSObKSbMfnNYLZW/riywnXeCA4mfS5XMv+z
	 PAOeyyhyDvQmfBbugWNH3c3v3k+bjW1tRYy5ua+cs751/wDW/D2j11Efe7KfJu+F9nSIw
	 ttJVsuotQIKX6+nXzaM79EClUmlFRVpn5RtiVzcbV+LMlkFUw8Bq1Ae2VVKwJy4OYwp5w
	 GUQ5T8PnE3TXRUtCsh4NDl0AlMPhL8J9PM6KL6fhlcj76xVWsUzERkR6YdwS8t8RhUTYU
	 GkFmMVHVh7y36vWh0gpOOWf4zbX20WQndrKRcTWKKlJuS2q/BzyDDEdNbWLDGAl0dtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683180;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=bFwRXxbVByu/f/h7ikQg810zWQXmkvhssi5v2gsAVMo=;
	b=wxSrPB+HK5ENvduI7WN0RMfn2fpQNps+pW+ePlSkeKBm9Pak+3l6ox+FtsQMv2oAciEt
	 TeQaEKnZskICPhrBy760bTf6dWuUjcWZ9M3Jf+KaCUTdXtIgyAj/Zq9izhcUdQRO3A/G2
	 4YxbVT9Gx6K7tEty3UO3avMRQwTZGR4GbtMwKSdfdYpal1Mx/Ztv3acrKCLka+hSwXfhf
	 YoJIGLp9rYHzbAuVnrgyqpWmlt76tPTNjUHYILylDdfqYP7ugkISuOOJeS5uElSSx77UL
	 blRm2SCaj/my2/onN2bcJu95WjdhDYaw+zLhtAVi6SurtfrlJgD8pF50dU6Te52jcHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=PVysImcf;
	arc=none smtp.remote-ip=212.227.15.18
Received: from mout.gmx.net (mout.gmx.net [212.227.15.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E674606A32F
	for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 12:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E674606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=PVysImcf
DKIM2-Signature:  i=1; m=1; t=1797683177;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:gOOS0go/W0lBk9GSGDYw5XSth92m
   ZKwSu+zyhSQTUKWT111frTqWBPq3m6kp9qJDfSTjWgHzLxlNm2vk62mksvrLHR5RkwnFOCJ+QvT
   faR4pP28tWXdFny90B+57KX37lcLQYLANhaHO84i5hsFrSeOMyAatk1bsLKv3+QpQexAjgF1mnu
   Dd8Wp2/mq8BC3gTu6nMJgp0nH/eXHJhxM9wpjHBvYvZR2UDFo65AHdIM7beuTTgOpK8wr48spkz
   f0HTw20+B/USs50T3q4lByZKJnzV5pHx9EpWFD0Bj+HMPcgs5hvCZ97ajPnMFhpK6KaGf8OIn4m
   Ksa8823iP38oIA==;
Message-Instance:  m=1;
 h=sha256:
   tPnvHw3dx9v6cFEAH8SqgSoxFai9V1CICHlBUR6ifjU=:
   bFwRXxbVByu/f/h7ikQg810zWQXmkvhssi5v2gsAVMo=,
  sha512:
   8VkIpuz0kxpIRTFk+2SxDSDgtqQJTF2/W5KyFnkObG6r8NI28B1ulW9sfCVv8Q//7VBVucbXxty7/iR7t1Uz2w==:
   fkQ4C3xaFqGPvWDxneYxiDTia8JeYZYkptEaR5Dfz9iS3rW+s4TXhgMwUByTy3KEnA1JkT8poqm7Q2b3yTDMog==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797683165; x=1798287965; i=deller@gmx.de;
	bh=bFwRXxbVByu/f/h7ikQg810zWQXmkvhssi5v2gsAVMo=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=PVysImcfei7woqNbUvwadb4GXEJADw1toJz8xGlflfjzH4HTu+JxYsC1Giw7Rtaq
	 MZg9hYJ8r9ojJCS2jU0Vf26cYfKE8/nlBviHKnDn+URhjXQEq1H4ZV9mEYujU/VCP
	 NWSDnfT/24K8JGXKcBCZqQDV6znZ3G0DfgM/oe3H4IeBvHZjyZe2K3MOPemB8XOJe
	 LzpUf6hL0vAmegVa6vIufB/P6q6s1QKvInGpLLUpG0i2Yc8wPe7K/w4Q4HIq7Xi+E
	 Lo1QBwhQqmOLPnf9YSdNC7jKAPDkmE5wyUse+rUHfC6Mb6GZlqURV4Oef5B64knmX
	 PFv9A5ZfNrHk83BWaw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MJmGZ-1xyuGa1mEj-00IIGl; Sat, 19
 Dec 2026 13:26:05 +0100
Message-ID: <6dc20064-e5df-451b-9b28-44ac9dbeacea@gmx.de>
Date: Sat, 19 Dec 2026 13:25:57 +0100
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
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <DNOFXE88JYT1.3JP5J0402DNCL@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Q/VJ5f6QLD8ffxW86reeJ1o/eLKXhGFz0J1eH/IUPx0BgZ2G3AG
 NpMcJekDR61qY5k45zlG9AzFWQqsyON9vM8GUEVpIwwGev3uaemAGFGcm+EFMvqAixZ5MUD
 UKF3lGsk75NTZB+Ey8G6iElGiut8ijsHlQUpCsO4kLezfOioVCOQhsax4l7X54Cy2wBSga8
 UuD2To4ODylp4DeZYJtYA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ma+wSa8W1EI=;ijcK0wMwklcUA5/iihthgRNgkbc
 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
 avPm5uZsd/7jWG7T/piVKAax

On 12/19/26 05:56, Alexei Starovoitov wrote:
> On Fri, Dec 18, 2026 at 01:29 PM Langston Barrett <langston@galois.com> =
wrote:
>> This affects kernels built with the interpreter, i.e. with
>> CONFIG_BPF_JIT_ALWAYS_ON=3Dn, when net.core.bpf_jit_enable=3D0, when th=
e
>> JIT fails, or on architectures without a JIT, and kernels using the
>> x86_32, arm32 or sparc64 JIT. Loading the programs generally requires
>=20
> Applied patch 1. Thanks.
>=20
> I bet you did zero testing on powerpc=20

I think patch #2 was for parisc, not powerpc?

> and just send AI slop as-is. Pls don't do it next time.

Alexei, instead of dropping such a patch, I'd prefer if you (or the author=
)
let the maintainers of the architectures know and ask what to do with such=
 patches.
As a maintainer of a "niche" architecture (parisc), I'm happy if other dev=
elopers include
patch proposals for "my" platform, since I can't oversee all areas of the =
kernel.
In this case, I'm really happy to give feedback or do testing if necessary=
.
All I need is how or what I should test.
On the first sight, Barrets's patch itself could be OK.

Thanks!
Helge
