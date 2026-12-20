Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728991;
	b=2k+jMjYhy3Cs2az3Dg+a3z+hx0SWqk8eGz7wErNmazpqsNw9SSkNpz3IBq9WwaTBtGd7
	 uZCqIZQHgjSQESWtcPvSN+8NFYo1IX5G9x7+8aWMVyuoEA1rrLo3CgRUjkBn+FWr6ewzF
	 HXDYqm47Ny7REnf/JvLPAlrvXUKMsLntEOeij3BCVMZ/d+kj7vlaEVobvYFrzceeFjeb9
	 aP1mSnbiTSteks6k69UfOrl5CVxwmHRO9QH/YpevOyiqlmU35sYGmf8LHD8QdSY5hX9QL
	 wQPChIggkT6ozfaatF/gCu3bMqj0C/M3cSv/nTJ0y6B1R3Y4ww6t87THavU0F1zXlHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728991;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:Message-ID:In-Reply-To:References:To:Cc:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=L6uXnHQQ2am+nHpcGLcv1MRqNQyrDP3Pvxl27xD7iBI=;
	b=vwCY0vpsSjQI+VIf+35aFLVHR1VmhABvhvyYTHsDVD/snLrPmS/ljjN6Rjz7hUYreVqX
	 njc7Ir/yKnCKv9exUvWuGhJMa7rm2hb57f2vfXb8e95aNrROEhxEa6JdvS+VfFEKGtXhK
	 husChj780q7nVtyiJjKbPNwlOEgIJv6sXwwv6kYi8ydFANBeMEYptqsEHAvHrcRKyIzkk
	 PGyVQUKJtu7GTY39j0BfPzHbdC9YktWq2pSS2N/B8OV8Pq8d+tnCq/SBMniyPhJHeLh8B
	 ETN4HMRwiv4HMW41fNpvCQsY57JPoMv6skDKMVwrNpzQvBdk3hg6Zz51r8OVlC9lw6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLqTkXcQ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E54606A332
	for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 01:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E54606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLqTkXcQ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa3c6e5fcso705966eec.1
        for <bpf@vger.kernel.org>; Sat, 19 Dec 2026 17:09:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797728991; x=1798333791; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:subject:date:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6uXnHQQ2am+nHpcGLcv1MRqNQyrDP3Pvxl27xD7iBI=;
        b=fLqTkXcQ/eHgdtWsqqdY02yUPUoJNbdKjWawdUIxi/6q1A3/ayBgFymu/1Ewq/TnPu
         3TUSkMRAXCXuBjfoCcEltQ8rb7usuCjiyYo3i55QsIXWyoxT1Og6syXMzeErbD6vMmFt
         g/t+AChfkwiTP99qJ8ahZ2Vyc7R7jcQgEhuZb5J48BxlPnqmOnUP9goFvpV6PUdiYmVq
         3HkKAnhq+jZJJ9Pp6aviC9Ykyh9CMe9pmr5aX3vcQ1y1vkzdw0rQguT16jBHrd12E7V+
         tbzPl57z2N8WvnDYP+2IegTRK0il59Rvvmgfqo4BanvN73z5kqqdA9Gr62PtAloBNwcO
         Ypow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797728991; x=1798333791;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6uXnHQQ2am+nHpcGLcv1MRqNQyrDP3Pvxl27xD7iBI=;
        b=chI67NZwjZ5CMEo4Gm2gKFyZFiuY1cbRs4Su5ruKuKh6PDbE1yCTrczgM51F0ZDXu3
         T2IDP6kUFmIx4iOtVPZry10GQ5DZNtF27n6naou1LQkA6SZ5RTTj95v74aM2ioatSLCV
         ihFK3UuruBmP8BqdiTpmYympo3hBu3nqHYbioD79v6bxhmDuzt24Tcg5rR2g8tWp2J2A
         p/XLuYuu84PZ3x7zFWoXQk7UWiXJy2YIPsHr57iRdIeQ1dCw3+OkBriwQbQV52Rp2cMY
         n8o0P1WnNIORcfP2iuB9kfYwooiN50Eg2N/ZvTX2ylauHXk3z1uXZrGRHX4fLx6dV0vi
         PCSA==
X-Forwarded-Encrypted: i=1; AL+hErHXPP2pffeeghNVwFXWp/Fl6ddiouwwBZ7bYdZhPfvuOSdY/kQNah4eImvsbDNAfR0oTtM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHh9qJjbj1+KRDSg+SRkOigC8GxH+htknv3QEGKQrvOGAquNMql
	UBjopgE10OLB+QeT8yj389UPRdJmDPeTVLdM9AMbdP0A8ZeSoMay5XtH
X-Gm-Gg: AZFdTZd1Gg9R5YrFnVg7nIEoE6h8a3peKcZjO7bFZ+SDjY655HdRnzMskDDPhQ+BPsK
	nhEnCBoYPSrl1Ni4bHDWxOPEZa3bUivH/6oikrPmx32vwm/J6kse/2yraIAYyzGs+izAPxPx6rE
	NKNH3xFuFL3WJ5YAiPh7cm6+j+E12GfL6JhorSSodudmHpplqaScLWd9fogmajZqaVnAulp1AAz
	OTwEY2QR69U1VE57z3deoZCMuyorUoxEn1f+HnyO9kNunKux0gB8O0cT9sRC5tvuhKb2SeXNlou
	19Kzk0IFa/aH/t5S7Rqh5rzoAoMx1QfM3Whb/o07p5HAjBcEAJJGTyPzptHPW2HmFy1CUvZ2stX
	UJ9Q9xTIcamULM+A6NPdw+890JG7u8Nn81pOftg5omU8Ye7n3rM3UOpzaaVuBFZaXBny94dpD6E
	cqjzO7aBNFOcAE37UvNPIngA0OIG4/JUsB5epiiWEQvcdUGFN7PkPwodiHu/VNeQXbP8QyS8zdv
	sGPOmY/UupTL7vtCXFvhZWtQ3JbqhGO69ZDrvJm7sVMm1urg0Grvhtn3fcY9wbYinadh2oveptQ
	y7+3HUQmpRBRwDweNL1oV/v3jl4Q7NdgX7vEjhh9t2Oc5/ONqS0XCfS0aXrQkYwPEg==
X-Received: by 2002:a05:7301:9e41:b0:36e:b3e6:ebe7 with SMTP id 5a478bee46e88-38a9a516e92mr4229753eec.26.1797728990474;
        Sat, 19 Dec 2026 17:09:50 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm10520868eec.29.2026.12.19.17.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 17:09:50 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
Date: Sun, 20 Dec 2026 09:54:36 +0900
Subject:
 Re: [PATCH net v3 5/5] bpf: clear encapsulation metadata after decapsulation
Message-ID: <179772807675.90179.1627585103980958387@gmail.com>
In-Reply-To: <179752403189.3147.17573078481350931796@kernel.org>
References: =?utf-8?q?=3C3e51e024c5bf5dd4846b440df46011e0c166326c=2E17972608?=
 =?utf-8?q?36=2Egit=2Ekyuwoncho18=40gmail=2Ecom=3E?=
 <179752403189.3147.17573078481350931796@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, dsahern@kernel.org, idosch@nvidia.com, willemb@google.com,
 horms@kernel.org, i.maximets@ovn.org, jbenc@redhat.com, ecree@solarflare.com,
 ecree.xilinx@gmail.com, jesse@kernel.org, julius@bairaktaris.de,
 andrew+netdev@lunn.ch, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev,
 song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com,
 sdf@fomichev.me, david.lebrun@uclouvain.be, alex.aring@gmail.com,
 nhudson@akamai.com, mtottenh@akamai.com, aglasgal@akamai.com,
 m.xhonneux@gmail.com, netdev@vger.kernel.org, bpf@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 17 Dec 2026 16:13:51 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does this cover every shrink of a packet without active encapsulation, as
> the commit message says? The clear is only in bpf_skb_net_shrink(). Two
> other helpers remove header bytes through the same bpf_skb_net_hdr_pop()
> primitive, and neither of them clears the record:

Right. v4 moves the clear into bpf_skb_net_hdr_pop(), so the 6to4
bpf_skb_change_proto() and the seg6 adjust_srh paths drop the record
too. That patch also carries the Fixes: tag for 2be7e212d541 from the
Low item.

> [Severity: High]
> This is a pre-existing issue, not one introduced by this patch. Since the
> commit message names the OVS fragmentation sink, though: should
> ovs_fragment() also check for a negative network offset?

No. The same check was proposed before, and the reviewers asked for the
code that leaves the stale record behind to be fixed instead:
https://lore.kernel.org/netdev/8842a086-aa7f-4d2a-936b-59dc35724d5c@ovn.org/
A negative-offset check would also miss stale positive offsets. v4
clears the record where it goes stale.
