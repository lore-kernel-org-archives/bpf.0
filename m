Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267596;
	b=IqkQYPKJvt0Dor48g8h2++RnwKZ7r7Px/GZmvLYn3+FNb/5gOzImOPzSlogL6f7GMz/w
	 DDtr+JMbq0Fx3PH2h817C1oEAQV7Z1UtgJMX4PhucIaVLCCoMO48iQU4V8m9gpwVawJCC
	 KJpqp7lhnzuHQyrUivbwAmH1ZfQT/MpSUWUj85UGU3ojXPnUzaKlRp0pEq0Ey5rWgwKaI
	 AEF63CTxH/9td8GhZ6AtxccuaJY8lulvT5xMbdf/Q7ejQJjIvYt449ZAXrSua4GhX+uOy
	 KHCsi/bdCkGYz0IbaikHi96PbRPj26rlqXq/CjHXx9IqYTf8dXIatxQD8awAbr7DJnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267596;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4TOoERl7+WdjevLBZ4/TXTHbPO9UHCFI1h9QkYOvMYQ=;
	b=QTZ4ajp7UoyrE4U98bpvWRlsu5CutEbsEUIifIL17ZP+64JqIkT1wRHLD4SnLQJJoyD5
	 ljKeg6PfwNVHl6pygtfz026AV+83cuFDiPsIcgDpZjTFlURa1Q/fnzkJ+BTAvtUQCkafV
	 2O3ygnKepMklDg1FHDNz0trV3FBaoVMC0tNtKTgoFEhf81FBtXXeVvDe38c5x7d6xTi+O
	 soJeeulkd/LvB0EJ4VKSKami4tfoCKU2nT9WKJZrOzCF89fJjVb7A9PKNUZRfbeCmtCO3
	 ei+sQeVnWSkUqHkvuDD4kcCShY1TIA89I724OMOBTNxcaQjCbo2cI04sxwgu+58NkCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lhr0F+vb;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4574E606A32E;
	Mon, 14 Dec 2026 16:59:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4574E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lhr0F+vb
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6F3211476;
	Mon, 14 Dec 2026 08:59:51 -0800 (PST)
Received: from [10.57.80.160] (unknown [10.57.80.160])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 477253F628;
	Mon, 14 Dec 2026 08:59:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797267594; bh=IjSo8jKllCCmjBHOBrmRF1zM3fVQY7DtkLGMO3q/Ktw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=lhr0F+vbgWFVQ3c1dRvayhrH1nEBsTcaDnpKO90bt8omg6VdmyffrMtdQT0RGQTSu
	 Gt967HTPzlnCSZ0wiT2Bv6EROXPjGvnaMpopXoWa5JKPiDffa6UpqGAHHh9OctOudC
	 SalmTmaI1+EYws5j0xjedMMEw/EBrnMPnKVKeP+M=
Message-ID: <795350b1-1556-4a20-8492-23ee47176c73@arm.com>
Date: Mon, 14 Dec 2026 16:59:46 +0000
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
Subject: Re: linux-next: manual merge of the bpf-next tree with the arm64 tree
To: Mark Brown <broonie@kernel.org>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Eduard Zingerman <eddyz87@gmail.com>, Daniel Borkmann
 <daniel@iogearbox.net>, Alexei Starovoitov <ast@kernel.org>,
 Andrii Nakryiko <andrii@kernel.org>, bpf <bpf@vger.kernel.org>,
 Networking <netdev@vger.kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 Linux Next Mailing List <linux-next@vger.kernel.org>,
 Will Deacon <will@kernel.org>, Ada Couprie Diaz <ada.coupriediaz@arm.com>
References: <ayAPBqgTKrRA8nLB@sirena.org.uk>
From: Ada Couprie Diaz <ada.coupriediaz@arm.com>
Content-Language: en-US, en-GB, fr
Organization: Arm Ltd.
In-Reply-To: <ayAPBqgTKrRA8nLB@sirena.org.uk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Mark,

On 14/12/2026 15:45, Mark Brown wrote:
> Hi all,
>
> Today's linux-next merge of the bpf-next tree got a conflict in:
>
>    arch/arm64/include/asm/insn.h
>
> between commit:
>
>    91df52e0ba0a9 ("arm64: insn: clean-up memory barrier types")
>
> from the arm64 tree and commit:
>
>    5e78ba604d50e ("arm64, insn: Drop the unused outer shareable barrier types")
>
> from the bpf-next tree.  This kept Ada's version of _MB_OSH, there was a
> case statement referencing it and they're both cleanups so it seemed the
> better side to err on.
>
> I fixed it up (see below) and can carry the fix as necessary. [...]
>
Thank you for taking care of the conflict Mark, the fixup looks OK to me.
> 							[...] This
> is now fixed as far as linux-next is concerned, but any non trivial
> conflicts should be mentioned to your upstream maintainer when your tree
> is submitted for merging.  You may also want to consider cooperating
> with the maintainer of the conflicting tree to minimise any particularly
> complex conflicts.
>
I share Will's sentiment : it would be great for changes to the arm64 insn
framework to go through the arm64 tree, and get some eyes from our side as well.
Especially as we do use it in the arm64 tree for patching, KVM and other logic  !

Kind regards,
Ada
