Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418372;
	b=PJrdM+Bg0/xvLrriu9ZJWyQvtS3V9vTylWLAlfdQJslonXw8EQUjVzrcmxHasLabLOoK
	 ylz2x+n7TLS0mHP3NRALgVOPI8ld+cdK9o250oMn2oqoBcGrDqOpuxVsz2U23zpQZhIGV
	 NKa1K6juGtAQqyJdcxWxZFyMaX3PuQP6w8a9tlLWD7cYBPRcuzVtpzntunQEuylIl3egb
	 FhSvzYrOdkOvYe0XnD9gn2SJEERBiFowzDIKR8a0EQ7u4Fulwv1QJQLkyuIHGQqOmsv3G
	 X8T+Z3wG/nTHaJc/GJF1Kb4qlGBVkOHbvFKU17jqd1fZ0kCNMiIVE4DMY5u0CN1oS+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418372;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=e4OlnpN+2Rk1bsDwSiS2gf6aUwF5wi5RlpRt5XvG2eQ=;
	b=cWIcDGOCZdDiVXpKn71cqpZlyf0McyDr7ss/nJElZb6gxyNcpsDVA9QdlcQ7q0bNXW9Q
	 o4l8iraUelJkZ0B1CJg19fAM51zApunOa57+tPNd6VZ9BRjf5U08eduf9PN+5wuYamA5p
	 6M1qoIKKpb+yOYTPDvSVFA2NwUbIFIQlV4a6t3onFWzD8coCOHXWur28vfJqwDI9StRlR
	 nV5lpF8yV43w7Lpi2F4ymJWfGj5MUtLibvyoy9FrAI16eskwI3RqUGwSkrk2Z8oojzsO6
	 fafihdfZ15sOBL6RsChb6YcIwjXcgteHYNT7sdFOebCTOHp+n2eecbnxHOhpjxbkG9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVTGPxUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755C4606A31F;
	Wed, 16 Dec 2026 10:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVTGPxUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8937C1F00936;
	Wed, 16 Dec 2026 10:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797418372;
	bh=e4OlnpN+2Rk1bsDwSiS2gf6aUwF5wi5RlpRt5XvG2eQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=IVTGPxUVYUN/A7tFveKB3zrJvbOTabdNFA68xWcKUdM2/3jAoib79cn3KhLBo7DSo
	 VrKg2qCRQZCD8GVE+gK7c0KSjYE8glBpDdtaFgCsbwLwM1HZAFxkaNNsCEBEA+TcVk
	 DORIEFd9BK2EH8NeM44k7QUFIRNkLx4NPmXyyufUaV5u9Z82y+yftr7oMcQHsEHPo9
	 AFKilp6UwKDeOAJ4M5a333S29TuA8tZTe+2aLpZWaRDoVCSV4TWF+5LElWaaSx+j/A
	 0Js+02YTgEjx60TVXpFv7aTFUvQcEpDOmi0MeeuvQPMlQcIXMjxlFKB2LQHC5F/ibj
	 tEHI7xHgg+LAw==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, magnus.karlsson@intel.com, sdf@fomichev.me
Subject: Re: [ANN] AF_XDP office hours
In-Reply-To: <8733ts7ol5.fsf@all.your.base.are.belong.to.us>
References: <aqPxxX9MeGmAqGy6@boxer>
 <8733ts7ol5.fsf@all.your.base.are.belong.to.us>
Date: Wed, 16 Dec 2026 11:52:48 +0100
Message-ID: <878q1pqyyn.fsf@all.your.base.are.belong.to.us>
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

Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org> writes:

> Maciej Fijalkowski <maciej.fijalkowski@intel.com> writes:

>> We feel that there are efforts on various sides related to AF_XDP
>> development so we thought it would be nice to have a mechanism to have
>> cross-company syncs or discussions.
>>
>> Therefore, let us introduce AF_XDP office hours. Plan is to have a meeti=
ng
>> every Wednesday 9am pacific time. Similar to what BPF did, we're gonna
>> have a public spreadsheet where people can put topics for discussions:
>>
>> https://docs.google.com/spreadsheets/d/16GL6AbdjDyT81cJ3-qUnYvFxqO-RlhtY=
TS68bfQQDbw/
>>
>> At this point we are planning to meet even though agenda is empty for
>> given week, this might change in a future.
>
> Heads-up; We had to update the meeting link -- the new link is [1]. The
> document above is updated as well.
>
> [1] https://meet.google.com/ibt-mikr-ycu

Hey everyone! Just a quick heads-up that we're taking a holiday break
from our online meetings. Our next session will be on January 13. Enjoy
the holidays, and see you in the new year!


Bj=C3=B6rn
