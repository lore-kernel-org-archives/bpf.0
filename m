Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908082;
	b=tYZ7DIMQQr8VBhHOoa1wtX0DngjRzoG14S1EL6kHCA2MlqhdXmEnrI/0c9nLkhSKsIFS
	 3HRHhiCIT4Z6BDEiiV9IEzuohVJ+CojeQRdhzrS/7TbxsG93if0BGE0lRI3XXOLsUM8sB
	 G1Oy+HIybHSaRrPGu2aXPepBs3VHtnKmPiK0+mBcC/ohDBOvub7Rm5C0NqiLEhZRwV6Ak
	 P14lo8AzaGifPhp/nxYoKMnmKkjgAwWtQ40ckwXOgojcEKOM1VxbzxtIVT5X8ycNoC1cU
	 I5vyyytqvsGj4vxfh9KG6RGjyzu8W6ySKrtTprgOHuaaBva0y0hwKKoyCbpfDMqKDsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908082;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Cc:Subject:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OgZQjPoQWSPJzGxF43KohZyaIFxpSNJjlj7n4c1eu0M=;
	b=DG8RXCRCO3NEeEN1Bhs9MW7sxXhEJ1Ibl6CiE5F+moLvHtRpnKQyZ0NbpKlWbSXodmM1
	 6ibQufNljcHfjzOjzltqZedH1Z+XfmYk4mzhJAltgFtxnNPC7/WM6BHnN28CUtYB3NSF8
	 VfY5OSuxFTEL/qGRn5LaUwaFc8zhirWPb9Cl9GQU6j06Tf5zIZv6dhlAJna2h4n8pTMIh
	 cH6bY7klkPWe6fSWiV9FlvBDcDlz03ayN5FYkWMmMxeNV3lLSWzabw7R0NLZ4KMEuRz64
	 4V8wgVVtoUKo4uk3nrK8IDV+8YPFjI7k9M9B32Zog9K9796955z126TdWdrSfDoW7Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CMwMM4HL;
	arc=none smtp.remote-ip=95.215.58.106
Received: from mta1.migadu.com (out-106.mta1.migadu.com [95.215.58.106])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F888606A339
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 13:08:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F888606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CMwMM4HL
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ST7jdhqTUtqPpJa5QQ7cSMyNH6ZMU6jE34mRRS55nrw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796908079; v=1; x=1797512879;
 b=CMwMM4HLU5dv5SiT6IiqcDlitapuA61ALJuef5pBKX94oBvshcAH7AManKPSPfvJ3mElXkIs
 lVZvaOF3Jzsl/iYj9XAhdx0rxg5/rfFepOMTW1FRcJpsWMYUbwyZkPVWrVbf5jHkFRgnSN0vRkv
 662zDq4JWrwcrm1q5WVlz/vU=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id deb5605b6f23ed99;
	Thu, 10 Dec 2026 13:07:59 +0000
X-Mizu-Trace-ID: deb5605b6f23ed99
X-Migadu-Flow: FLOW_OUT
Message-ID: <57e1a836-ce34-4d4f-9ec5-9b97cf440cd0@linux.dev>
Date: Thu, 10 Dec 2026 21:07:51 +0800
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
Cc: cui.tao@linux.dev, josef@toxicopanda.com, axboe@kernel.dk,
 ast@kernel.org, alexei.starovoitov@gmail.com, cgroups@vger.kernel.org,
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org,
 bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com,
 daniel@iogearbox.net, linux-kselftest@vger.kernel.org, cuitao@kylinos.cn,
 ameryhung@gmail.com
Subject: Re: [PATCH v15 0/4] blk-iocost: BPF struct_ops cost model
To: Tejun Heo <tj@kernel.org>
References: <20261203150338.2625598-1-cui.tao@linux.dev>
 <da5360172da991a2944d15e5a677f2f8@kernel.org>
From: Tao Cui <cui.tao@linux.dev>
In-Reply-To: <da5360172da991a2944d15e5a677f2f8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Tejun,

在 2026/12/9 14:04, Tejun Heo 写道:
> Hello, Tao.
> 
> On Thu, Dec 03, 2026 at 11:03:34PM +0800, Tao Cui wrote:
>> This series lets a BPF program take over the cost model of one
>> device. The BPF model provides calc_cost() for charged IOs plus two
>> transfer coefficients for the completion-time sizing, io.cost.model
>> selects between the attached model and the builtin one, and enabling
>> and disabling the controller stays with io.cost.qos.
> 
> I think this is a useful feature, but I don't think developing it through
> review like this works. This is the fifteenth version and each round of
> rework still brings new bugs into the basic attach, detach and switch
> paths, which then get caught by the bots or in review, and the next
> version repeats the same. I'm out on this series.
> 

That's fair. I should have worked out the design and made sure the basic paths were sound before submission, rather than through repeated rounds of review. Sorry for taking up so much of your time and keeping the bots busy.

I'll stop respinning this series and go back over the attach, detach and switch paths and validate them more thoroughly on my side.

Thanks again to you and Alexei for all the reviews.

Thanks,
Tao

> Thanks.
> 
> --
> tejun

