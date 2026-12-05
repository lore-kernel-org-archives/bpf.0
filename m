Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464447;
	b=N31eZC7IGdVdFKKORGQ6mznpVMppFlgVpL5ARRb4EdyHOiLvEdKNw+awOMuHw7KmyXps
	 cN977ResVrxPGIvaT5G/rvG6NHol241ExtEy3NMMHcrjin1jPc+TPsg31uZWkCBgpiu/Q
	 St6rkgeOzjVydAI+EEicqKn0hsP7m2Ym3PYDd6E/a5q4OPq7DwlCqLyEsq/weweXm4iXW
	 VJk8VfLGkK9y581+6AuhK8OMSIwZmUDCsa7HBPw5EalrqGAwOYqKho+YSnKnq3niWxFlx
	 B3HbbX22OR7fxnwmrBe7hmeY4QthCgwK8CZCcyTT9vn0L8pyA4Z5gm/LXv5hPGoTGRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464447;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Sqg3PDLenIbvpZ1ch6Mjh6PH2WSc5mpyZ3QBBRVx3UY=;
	b=Va4y4+fwy8YmE0aa9AJ3KimiVVKq9dWu0MJVMbwQXIXumuB/obc1elz03dQrhy7dz/EN
	 sM+yYhTWQcGNMr5uk3nY6zURiZKeURAaewm05qfHxqgrvfDtgCfJcDWffOWdkI7csqjk/
	 cUDPZ4QPzmOePi9g4yVge3VMgS5OBGBGUeoBrREBA3e4N7h1JZ3mD0Pn2P9WqpFFjTz5e
	 +ATfOkLgUgyDUGLraMMSqIQAG6+nA9StYH91UogQY5ueref25QZmVM8WFOOMqTO2F7KvC
	 aa+SDBSvJtzZz3/8d2YcUwEDwU56bLWaxM+g+mF6vIG8i4BZQKX1ffIN3IOMTYc3XOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=V9J9ggLB;
	arc=none smtp.remote-ip=185.70.43.25
Received: from mail-4325.protonmail.ch (mail-4325.protonmail.ch [185.70.43.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44423606A322;
	Sat,  5 Dec 2026 09:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44423606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=V9J9ggLB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796464442; x=1796723642;
	bh=Sqg3PDLenIbvpZ1ch6Mjh6PH2WSc5mpyZ3QBBRVx3UY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=V9J9ggLBOPUCFUIAa1BsfKEhaRN3TYhwJ1DnI4IbWS5zDeSRFxn/nPCgEwKlZc8qK
	 W+6VPYYlOpBkno5E4mgqFCBGRYsz48Zd6dAyNupOS66/FtfjGHK14kWzMUHWRPHTrA
	 BO93drGrsr9geQ4WSehLg+RTHSwZAhi8cuzv4iSTi51PSqfRI74w+ZbiVy8tqyuSh7
	 e8Ekx3NN5sZsn93Ay8Km/HFP4t4DzwKSNpI/MFtHHUZg7sfOpVoDURRd8lavJ52qJS
	 gDulm3uho8OKfo/iFBmZWMVusSs4y/4QkYx5f4kPv+CABz64+7UxZns4bFTVY2QLQy
	 2N3nf7XEIyY/g==
Date: Sat, 05 Dec 2026 09:53:56 +0000
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
From: "Can H. Tartanoglu" <canhtart@protonmail.com>
Cc: "bpf@vger.kernel.org" <bpf@vger.kernel.org>, "ast@kernel.org" <ast@kernel.org>, "daniel@iogearbox.net" <daniel@iogearbox.net>, "andrii@kernel.org" <andrii@kernel.org>, "eddyz87@gmail.com" <eddyz87@gmail.com>, "memxor@gmail.com" <memxor@gmail.com>, "martin.lau@linux.dev" <martin.lau@linux.dev>, "song@kernel.org" <song@kernel.org>, "yonghong.song@linux.dev" <yonghong.song@linux.dev>, "jolsa@kernel.org" <jolsa@kernel.org>, "emil@etsalapatis.com" <emil@etsalapatis.com>, "ihor.solodrai@linux.dev" <ihor.solodrai@linux.dev>, "alan.maguire@oracle.com" <alan.maguire@oracle.com>, "acme@kernel.org" <acme@kernel.org>, "jose.marchesi@oracle.com" <jose.marchesi@oracle.com>, "david.faust@oracle.com" <david.faust@oracle.com>, "nick.alcock@oracle.com" <nick.alcock@oracle.com>, "bruce.mcculloch@oracle.com" <bruce.mcculloch@oracle.com>, "nathan@kernel.org" <nathan@kernel.org>, "nsc@kernel.org" <nsc@kernel.org>, "linux-kbuild@vger.kernel.org" <linux-kbuild@vger.kernel.org>,
	"dwarves@vger.kernel.org" <dwarves@vger.kernel.org>, "llvm@lists.linux.dev" <llvm@lists.linux.dev>
Subject: Re: RFC: vmlinux BTF from clang -gbtf, stock lld and a libbpf tool
Message-ID: <nhYdnyA2nZY_CJx5Ppa9t4dM765KHFQGsdWU9B-MOcU_dzpbOHpBLnQ2Tj8wbQA5mGXTkG73a-E9P9NzWNGbKggwa8y6aoXdpe_MLaVVVgY=@protonmail.com>
In-Reply-To: <DNCM4BUCOCJH.31LQ4X8EYDTH9@gmail.com>
References: <5_2j2Qu0yqAfDduigqWyA3PiXe1QR1QYpa84SI9cQ8KqCRbVCTtNHJT6FodDVEvSDlwDhZM8Uy0FqqYwI6TXV4ZQ9-L54QgJD0sRG3KaZWY=@protonmail.com> <DNCM4BUCOCJH.31LQ4X8EYDTH9@gmail.com>
Feedback-ID: 31132479:user:proton
X-Pm-Message-ID: dfd2b9d93d20808e3e76950139a845c76c9af0d3
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hello, my email server has been acting up, I thought the previous email had=
n't gone out.

Will get back to you on the feedback


Sent from Proton Mail for Android.

-------- Original Message --------
On Saturday, 12/05/26 at 08:15 Alexei Starovoitov <alexei.starovoitov@gmail=
.com> wrote:
On Thu Dec 3, 2026 at 6:16 PM UTC, Can H. Tartanoglu wrote:
> Hi,
>
> Alexei asked in llvm/llvm-project#183915 [1][2] for native-vs-pahole

you got feedback before. ignored it and just resent the same wall of text..=
.
what do you expect?

