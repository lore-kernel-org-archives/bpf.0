Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797018492;
	b=t8kSUy1LcYR9U8RzEsNUv1tXEYZuDq/TvY+BBOkTh9gtUdkMYuCIUJP+MXquoHTIwn6h
	 m5/hIV0AQfiIaRU81o915J3Uiv7UdDUtdb6gN54g+tJWBx2EmSGeE3FcmezPkooFqVo04
	 M5R47w2WocppYWhDPGaBtVh1fs6bevo31QagUO95mLnRbVBV+bEZl79xmBn56IRjmlFWY
	 EdOQHGsH3Vq+TgyF+UCXUCDyIoSpTU63qmjt9mlnhdPAuD0Qnn1BIgbipDOHypetkxbY4
	 ZlIKhcqBqLPYeZovvrnLepd3rnuZPHs7ldnAODVQ/3VwADyKAMVPBTjRPK49IX41FBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797018492;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rnxvhLawh5B3QeRMSeq5ZH8gQluvAAVZVsX4SrygfF8=;
	b=k+uFF83t1J3F/odYqNDUna0442YCyUoCwOZoH5HymsTEn7kh6rTvyoRzZmFOJgPmISth
	 5CzK3WRLEs9CIvBBLZRVrFU59qq8wdjoMiPEG5fbGIh11gFi/lYLg3bvYAJlJQhMxlRY7
	 mJWJfoMhqrPJQV0pNcDlM+8X3W8QpMli77skrbwiSa02X9+qA1XU9tD+qwGh0HN/EbcpO
	 h42pBy3zIO+f0c/8dxQGjcEUIBMl4x5VgBU7SlG2SL4hU9t7ck5cowMuwJoVMqyre+R8I
	 8XAJVOZdM/aOF6H60JxY9TsGdMvQTVrjJ7zjCeGesQvm5/SyBCp5p9SJajWefv4AgNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GNPmPq1N;
	arc=none smtp.remote-ip=91.218.175.168
Received: from mta0.migadu.com (out-168.mta0.migadu.com [91.218.175.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1EB606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 19:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1EB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GNPmPq1N
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=eF5Lb4ZZ7AJZmNUaFXea5BN1TyarxKaoTLFguqCdW/c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797018489; v=1; x=1797623289;
 b=GNPmPq1Na51q0qCGMbVfMiDblSze9WUeOhnG6pDYP9DBb021/tEryHsU9ApGd46YLk+ZlxDz
 LfSJnu5GJrpFQc2fw1N2NwXKZjJ8EIJ+1wQuapm2t+4RGXL+VUpPBUnSBuhGtcUQWNJj4TzzNC6
 AS9CDjC+TGs04+X+t6Qr+JB4=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 91a81971bcc298af;
	Fri, 11 Dec 2026 19:48:08 +0000
X-Mizu-Trace-ID: 91a81971bcc298af
X-Migadu-Flow: FLOW_OUT
Message-ID: <54fd4a21-529e-4713-9f71-bc39a84b6a79@linux.dev>
Date: Fri, 11 Dec 2026 11:48:03 -0800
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
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
To: Nathan Chancellor <nathan@kernel.org>,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: ast@kernel.org, andrii@kernel.org, daniel@iogearbox.net,
 bpf@vger.kernel.org, dennis@kernel.org, tj@kernel.org, cl@gentwo.org,
 linux-mm@kvack.org, akpm@linux-foundation.org, chris@chrisdown.name,
 acme@kernel.org, yonghong.song@linux.dev, eddyz87@gmail.com,
 martin.lau@linux.dev, nsc@kernel.org, linux-kbuild@vger.kernel.org,
 ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
 llvm@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
 <DNF2EAZH47YZ.COJV5I8150K5@gmail.com> <20261208203007.GA3637786@ax162>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <20261208203007.GA3637786@ax162>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 12:30 PM, Nathan Chancellor wrote:
> On Tue, Dec 08, 2026 at 04:25:56AM +0000, Alexei Starovoitov wrote:
>> On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
>>>   include/linux/compiler_types.h | 8 ++++++++
>>>   include/linux/percpu-defs.h    | 2 +-
>>>   2 files changed, 9 insertions(+), 1 deletion(-)
>> Nathan,
>>
>> this is a prep for GCC build, so kinda in your domain.
>> pls ack so we can take it via bpf-next.
> Sure, this seems reasonable.
>
> Acked-by: Nathan Chancellor <nathan@kernel.org>

Alexei, gentle ping in case this slipped thru the cracks.

Thx,
-Vineet
