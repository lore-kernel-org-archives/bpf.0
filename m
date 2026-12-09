Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814188;
	b=Tl/LAh/AS60XiYQsoYN0sN1UylcNTfhmh0z51dS9NFbYpjhDa4XwxBvszgLPu3AYkIjK
	 tk8JTMfCG5qMSuOx7QDMMIDrz3tdK296B3zTOgLDycwx3yNTzDOx0eFllWSD2VUKqT8sg
	 pdrbveUWyf4K63Tj/bDeU1g2GHzVbrgoDxpu8rZo5LIKYVO6u4cdNDFP4J8Nr+j3tx3zu
	 +2SPzRptvsdNIBkZ4AS1lP6CoC2hu7B6qDFN3w0EUSSBlDthTncpJM+Rp7oFZqnwBl8Em
	 pebRZO7y4tPRP42GQBz5lI7qC5e8z+m/AEjRZy2OkZDCmVMv4THyHSVhByaH69NxDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814188;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=yr48t7MYguN5+mB4a1G1sOltXGqooNn/iV4sGx+6PWo=;
	b=1oPHOLt+BbHg4Qd7BzKKxc7Z5pa/qFgSPg8X+8rvEDyuslykl6y23ja57sP6wb+eC7cN
	 rEs6OaJntqn86E35RCii6lqaQgM9eXWpESIueH7Cj4sgzxhCgZswzsHCLkhqhW1q7VeYL
	 KHujByfDr1m2m+fFPF8KdvxfAKPJjaSMs6GrNcXxGOlHdtU/4+/mwroykrHQ6iFhCoYez
	 oq1vRFBJ6UvzsNMe0UsPqc7Z5hYvVcyaJZKkbr3AouorwaAkAjNaDXf+pEvYlLgy/s0pU
	 3i6HIObcHBe4Elv6QqCQ0JtZetlBkrC/TC2H1Zexx56B2HrfkCp2wJOQjVXs90lc1Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LjzhlLW4;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35A4606A336
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E35A4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LjzhlLW4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796814188;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yr48t7MYguN5+mB4a1G1sOltXGqooNn/iV4sGx+6PWo=;
	b=LjzhlLW4UOWYgpTXlK7MrFWYEwqgzVp4oipe4QyCU3ezvF+nHBscTpBtW92qpxyc8jA+/G
	Suv7NCBWY2PZE7ion9eM/nlTtb0bFy0oWKMWR8cJdEJLQMW1msL76eTGygDRQQOf3BXWCY
	0quQGAJiVCEnN9D/7rs9QbGblYnyDAM=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-518-SANqUpQ6OQK5rJHfBrzG2w-1; Wed,
 9 Dec 2026 11:03:00 +0000
X-MC-Unique: SANqUpQ6OQK5rJHfBrzG2w-1
X-Mimecast-MFC-AGG-ID: SANqUpQ6OQK5rJHfBrzG2w_1796814177
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4A5391800BC3;
	Wed,  9 Dec 2026 11:02:56 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D31DB19560AB;
	Wed,  9 Dec 2026 11:02:48 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	aleksander.lobakin@intel.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	henry.w.tieman@intel.com,
	anirudh.venkataramanan@intel.com,
	michal.swiatkowski@linux.intel.com,
	jbrandeb@kernel.org,
	preethi.banala@intel.com,
	kiran.patil@intel.com,
	dan.nowlin@intel.com,
	stephen@networkplumber.org,
	intel-wired-lan@lists.osuosl.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	alexander.nowlin@intel.com,
	aleksandr.loktionov@intel.com,
	ivecera@redhat.com
Subject: Re: [PATCH net v2 01/10] ice: replay UDP tunnel ports after a core or global reset
Date: Wed,  9 Dec 2026 12:02:39 +0100
Message-ID: <20261209110246.1130521-1-poros@redhat.com>
In-Reply-To: <179676855713.3148.7556078167147902437@kernel.org>
References: <20261207102028.1027184-2-poros@redhat.com> <179676855713.3148.7556078167147902437@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Tue, 08 Dec 2026 22:22:37 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: High]
> Does this call come too late in ice_rebuild()?

[...]

> The same thing happened before this patch, because the ports were never
> restored at all. But the patch is meant to make tunnel offloads survive
> these resets. With the call placed here, the configuration that uses
> tunnel rules still breaks.

Agreed that this is not new. On E810 with a tc flower drop rule on a
VXLAN device, a CORER ends in "replay VSI failed, error -5" and "Rebuild
failed" on the parent kernel and with the series alike. The patch does
not touch the filter replay. It restores the ports for the parser, which
is the case from the commit message. Replaying the ports ahead of the
VSI rebuild reorders the rebuild and needs testing with offloaded tunnel
filters, so I will send it as a follow-up.

> [Severity: High]
> Can this race with udp_tunnel_nic_unregister() and access a freed
> struct udp_tunnel_nic?

[...]

> Is that accurate? Commit 1ead7501094c replaced RTNL with utn->lock for
> serializing table operations. It does not seem to protect the lifetime of
> utn when the caller does not hold RTNL.

Correct, and kernels before v6.17 still have the ASSERT_RTNL() in
__udp_tunnel_nic_reset_ntf(). v3 takes rtnl_lock around the call, the
way i40e_rebuild() does, and its commit message no longer has that
sentence.

> [Severity: Low]
> Should this replay be skipped if the PF fell into safe mode earlier in the
> same rebuild?

v3 adds the check.

pw-bot: cr

