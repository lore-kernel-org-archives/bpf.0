Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535595;
	b=m6/MhdQLNWFQvdgjSeow1VKVT88Zkm/yUYy6D8nAnN/88eDln38SsRLlyk9onNHlOkHy
	 fL5v6/ZIs/diX0BglQHFavBniz8/U+7myTvDlXCKhrm/PYrRpTUaeqISwKNFqmf0gZ0VJ
	 3nra1YG88/GalMtc8VPAhXb9BZmEQH7n11kEBef8EnUhhmvJFfo1nXWcfJ5wuR4Mq1U1q
	 hNq0FLN2jcTsC5lA/3JVfYW+NKBCmydJ6fwXAe2vhbqua4dkdYELgaMlLBFejgu/TPqwi
	 89AfZEIzlDB2tes0j0RC+2njqPoOAVdGHwi3ndcIFPxrTn48ApexnzI7EfnwWSF5MDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535595;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yy+V4nWrW94Fu7nip8LPQgb1IKsvicYoD7Gb8fwAz4U=;
	b=oJm4ayfmQbhosIbaYn3YYlnsIWOzXfZQSaeXEsfZwy97GWaMWjpyY9LPl67mEENYfGk0
	 dKwREQAKEANCTnmVvSPy5MGdiXEmnVD36RDMPaOI4ClpkDFfuclulmUM8ao2NwH36M+55
	 FZDIhXVXBiRJonKO03z9AkRM5K6/6fml1RJy62WnsZ+CPG9HKmKaz0f1EpvE9J9VCM33P
	 KYVtp9ndrRVuGFhrEf2jOTNAv/67pEyXsa7PUyXN7MO38ATTd6Xhbi9Tj+4tn+MeD1Wa1
	 4RlyneL6xspwiuwmgg4604rRHFBpSwr3mRB0pPalIguLSy3as1pfnU8aF/Dyg4LrMNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=LgszLeO0;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54927606A682;
	Tue, 29 Dec 2026 09:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54927606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=LgszLeO0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=LgszLeO0OrY/uzBh4bhkIpnMxGCRv2Mv0acoIZ7fmDiKiBnGew2Snu7i7HIUUeXdTpjOpgJpAvXzH
	 pMfs3hReVjUGXyfHTmwQ2GD+f6ROOhEMnwoBXZt1JYSA0u8+a1KksKmGUKpsA5aSO3fKvg+uF/zLAn
	 Bj9/ExyVmsphoW0M=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app09-12009 (RichMail) with SMTP id 2ee96b3379a8283-883ee;
	Tue, 29 Dec 2026 17:13:12 +0800 (CST)
X-RM-TRANSID:2ee96b3379a8283-883ee
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from localhost.localdomain (unknown[223.108.79.102])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b3379a6bb4-931bf;
	Tue, 29 Dec 2026 17:13:12 +0800 (CST)
X-RM-TRANSID:2ee96b3379a6bb4-931bf
From: lvjunyu <lvjunyu@cmss.chinamobile.com>
To: sashiko-bot@kernel.org
Cc: lvjunyu <lvjunyu@cmss.chinamobile.com>,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	ralf@mandelbit.com,
	bpf@vger.kernel.org
Subject: Re: [PATCH RFC net-next v2 1/5] net: update complete checksums in
 inet_proto_csum_replace*()
Date: Tue, 29 Dec 2026 17:13:06 +0800
Message-ID: <20261229091308.1523170-1-lvjunyu@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-291108@kernel.org>
References: <20261222092050.523576-1-lvjunyu@cmss.chinamobile.com>
 <20261228024749.1312869-2-lvjunyu@cmss.chinamobile.com>
 <sashiko-outbox-291108@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Thanks for the review.=0D
=0D
Outer UDP seed on non-CHECKSUM_PARTIAL GSO skbs=0D
=0D
You are right about the state: udp4_gro_complete() writes the seed with=0D
~udp_v4_check() and sets SKB_GSO_UDP_TUNNEL_CSUM while ip_summed stays=0D
CHECKSUM_UNNECESSARY, and __skb_udp_tunnel_segment() consumes the outer=0D
uh->check as a seed regardless of ip_summed.=0D
=0D
That is not changed by this series.  For ip_summed !=3D CHECKSUM_PARTIAL=0D
the helpers took the csum_replace*() path before the patch and still do;=0D
skb_csum_is_seed() returns false there.  Fixing it needs a non-PARTIAL=0D
case in the helpers, where the position cannot be the discriminator=0D
because csum_start/csum_offset alias skb->csum.  I would rather handle=0D
that separately.=0D
=0D
Nested tunnel after a partial segmentation=0D
=0D
The same field gets the seed formula with pseudohdr =3D true and the old=0D
no-op with pseudohdr =3D false, i.e. as before the patch.  What the series=
=0D
changes is the other direction: complete checksums at or after=0D
csum_start (the LCO outer checksum, the fraglist GRO inner transport=0D
header) are now updated in place.  A complete checksum before csum_start=0D
in a double-encapsulated packet cannot be told apart by position; noted=0D
as a remaining limitation of the heuristic.=0D
=0D
gso_type load ordering=0D
=0D
Agreed.  v3 checks ip_summed before reading csum_start/csum_offset,=0D
returns for sum =3D=3D target before touching shinfo, and compares the=0D
pointer against skb_checksum_start() before loading gso_type.=0D


