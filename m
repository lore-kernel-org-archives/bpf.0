Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469754;
	b=TANC6Dv7vsPifFgeEIzkB15P7LckuW64rCNXwdibQLWJ0/DmV+gxjBshg1R7G0jyk/6j
	 MnQhRRDOpda+gbouisPAx9HK034rjCwsS+5RPbMIBv+3QkYHkQEM3+flEm04A1TUPdnB5
	 9RygmgnLPwTQ65UfdFm0ysRqYowPagQkrlqKX6K/ZATZNcYZbSwjGmXc5SL7OsbZFqY66
	 QAS9qCmXgXqQMN2BfoodCIh8bzI7Fr6mipfuSi0PtHHDZxxQTQfKFetDOyryEJ/InqfkM
	 Pluf/rO+oKkPapXwvrmFDAZxlj7Ia0vHverv+kgWTcVpqK8iMj8WTcDctuejC7DGdFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469754;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qAN8ruWzR89k9Ng0QZ1Q7WAIKJ8+iiRzl4ejp8TVyWw=;
	b=EZKTS9Ch6goIKiBlEZDA0WO23JpyOo44xYT2aksGtq7WyNKUGfhTA0gXCkzdEjMjuEv3
	 41wfyvUdYOFiuJXSOULoFs6zqav4RLVx9Pepi59oYffZXtL3idLndfwlu97GSmv53mkCi
	 B1ISygIM86K9nwMZwifxsTOf+fZCGZC+Guq3LE1Ik7qFa6DN//JqXIj5jc2cQTQ9tOCra
	 BzfRVKinZwfA0Tl3y2c9XAfYXEhdvyqdCaXVfADq7+vp/aCHeIngE8IXygauJZKIWNhBk
	 IHCzUTHv0y1Aiu0CAKIyC+/udQK8g5KStAE2RcGOxulxUlGnt3JUMSkLW/i+PcMja0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PWzXTdEr;
	arc=none smtp.remote-ip=95.215.58.172
Received: from mta1.migadu.com (out-172.mta1.migadu.com [95.215.58.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD455606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD455606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PWzXTdEr
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=S60RyZRLZlTcYEEYpbIbCDdS7Qk39nLLnIiuG4t8740=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797469749; v=1; x=1798074549;
 b=PWzXTdErHTQxttiaM80IWgaAY98L+gjp3XThpGIQbuxeYgd6KunNHt/tVOAktabBTJEw2Mns
 FaAeAtYadrB+jb8Nk5xt0l6zofNmRj2ptuFutHnA+YqD9opUv6u6aN1DhXUFfJw3yfNSgFl6d2d
 wud0/K9wCrlM10izmGbUCwqA=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 39031b5237e82e86;
	Thu, 17 Dec 2026 01:09:09 +0000
X-Mizu-Trace-ID: 39031b5237e82e86
X-Migadu-Flow: FLOW_OUT
Message-ID: <580d8fff-e194-44e2-a1e7-c127247b3311@linux.dev>
Date: Wed, 16 Dec 2026 17:09:04 -0800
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
Subject: Re: [PATCH bpf-next v2 1/3] libbpf: Set map-in-map slots after all
 maps are created
To: bot+bpf-ci@kernel.org, bpf@vger.kernel.org
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org,
 martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, andrey.grodzovsky@crowdstrike.com, jemarch@gnu.org,
 david.faust@oss.qualcomm.com, martin.lau@kernel.org, mason@kernel.org
References: <20261216223623.1795514-2-vineet.gupta@linux.dev>
 <1083f150b335ef637671d22d3fad0afc6207ccc103c6b4d150714ded87859378@mail.kernel.org>
From: Vineet Gupta <vineet.gupta@linux.dev>
Content-Language: en-US
In-Reply-To: <1083f150b335ef637671d22d3fad0afc6207ccc103c6b4d150714ded87859378@mail.kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/16/26 3:22 PM, bot+bpf-ci@kernel.org wrote:
>> libbpf: Set map-in-map slots after all maps are created
> TL;DR: Nit only: the error path in bpf_object__create_maps() uses a convoluted
> nested ternary to pick maps to close, though bpf_object_unload() may already
> close them all, so the loop could be simplified or dropped.
>
>> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
>> --- a/tools/lib/bpf/libbpf.c
>> +++ b/tools/lib/bpf/libbpf.c
> [ ... ]
>
>> @@ -5985,8 +5999,17 @@ bpf_object__create_maps(struct bpf_object *obj)
>>   err_out:
>>   	pr_warn("map '%s': failed to create: %s\n", map->name, errstr(err));
>>   	pr_perm_msg(err);
>> -	for (j = 0; j < i; j++)
>> -		zclose(obj->maps[j].fd);
>> +	/*
>> +	 * Close the maps gone over so far. The first round has done the maps
>> +	 * before maps[i] that have no static slots, the second one every map
>> +	 * without static slots and every map before maps[i].
>> +	 */
>> +	for (j = 0; j < obj->nr_maps; j++) {
>> +		bool slots = map_has_static_slots(&obj->maps[j]);
>> +
>> +		if (k < obj->nr_maps ? j < i && !slots : j < i || !slots)
>> +			zclose(obj->maps[j].fd);
>> +	}
>>   	return err;
>>   }
> This isn't a bug, but since bpf_object_unload() in bpf_object_prepare()
> already closes every obj->maps[].fd when bpf_object__create_maps() fails,
> could this loop just close all the maps, or be dropped?
>
> The nested ternary and the four-line comment are needed only to pick out
> which maps were already handled, and it also relies on init_map_in_map_slots()
> having reset init_slots_sz so that maps[i] is treated correctly in the
> second round.

Right, bpf_object_prepare() already unloads every map when 
bpf_object__create_maps() fails. v3 will close all the maps there and 
drop the comment.

Thx,
-Vineet
