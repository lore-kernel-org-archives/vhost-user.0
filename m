Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798873587;
	b=IejhnWLyKKJ9FxmEvjDxZV0s8URusCXwjNs40w1y0tsP09iPtYf//OE0yLSpMYzf+dR9
	 AgbvQ3YpC4DDiY/3MrQc/sBDTGZjcps1u6DoKvgXF6z+sKtdQ2KW8tadropyd+hutKxih
	 kbZqH5aDbaL/3EUPtsrc20ZvYyZNBzfqY2sRfeXGAyLwQqaxn2H1gRZ9xv4lYegp/vuAr
	 UQIyvvPATQuw/FE69ptGz83kXOUH/DxH1521BKkvNJ3I3sG8KBQUXUB5BcYUk8pUp/TM3
	 tH4KlkRI/tISWIYClI/0/EiK3psFAuWj/wEop5EZEs3v6fk7KFUIka28WpZUPPCTusg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798873587;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=EoSFvU/bdWFq+i+OW5qpeqKyRS7juAXt+Kj9/pyGvXI=;
	b=PmSeMMRl0sCC1UN1unilVk0GKZA8KbzoXSUnxTRajtJAWgFmHxsVRDyzttjpU/laRmVW
	 Lyb+B5QQeK4GlZnyN7n5MCaBPUnX76tUwxHRVcxdNLJt2aTGg3lZrWyXpIjrwFCnVJKdO
	 2mYUoyPpGYUVsN6qFUsGb+qy4GuBM+7DS4cXMAm3xt0+Jpkoe6JxrbylsNsCjKjMJn4ox
	 kHvqgXFUcKrLorJO0VPs/0gZH3K0pmEIhqjpD0GLExL99LSlaQkrwebypykZI0+wKUDyL
	 7F83uGs2XIdCaDe2Xi7Fh4V/AOZ8ykQKKx3LrwbtdlIEpABxusfIxcCz78bomB6oqVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dv+1B6wK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A088606A31F
	for <vhost-user@lists.linux.dev>; Sat,  2 Jan 2027 07:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A088606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Dv+1B6wK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798873586;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EoSFvU/bdWFq+i+OW5qpeqKyRS7juAXt+Kj9/pyGvXI=;
	b=Dv+1B6wKwQfMz3wmB3Hv/G0qhE4JvAAeWuAU41uidDTxfC3VQR/P0sfPrh8ygjMGHa/pp/
	ZR45DVMltqduzx5eaWV2NX+V2qOaYVbWr/J7EaW5Q3ok7mgNgSHOV5a4egDx6PyrTYWUEa
	A6AOq2FqHH230VirlkagTokDFOTE+3A=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-576-9u9CdpoUMBuYvk8v7O3wqg-1; Sat,
 2 Jan 2027 07:06:22 +0000
X-MC-Unique: 9u9CdpoUMBuYvk8v7O3wqg-1
X-Mimecast-MFC-AGG-ID: 9u9CdpoUMBuYvk8v7O3wqg_1798873581
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D9FF1196562C;
	Sat,  2 Jan 2027 07:06:20 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 022993005375;
	Sat,  2 Jan 2027 07:06:19 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Sat, 02 Jan 2027 11:05:31 +0400
Subject: [PATCH v10 13/26] docs/interop/vhost-user-gpu: document replies
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20270102-issue-4848-v10-13-17d52b982b55@redhat.com>
References: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
In-Reply-To: <20270102-issue-4848-v10-0-17d52b982b55@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1600;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=UK+yxQ3Yvcjikk0rWGw4Uw8FbF2SLrCAZO4sHkh8xMI=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrOKG8WLpH7M9/MroqwZtxNDRW1kaDg03WI1DSH
 qu2i9twgbqJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazihvAAKCRDa6OEJdZac
 5QqMD/9l4NgS/QzK9DBsqAlTl+6Et1y0znR3AFcQj25f2bwhu6RcmaONp2l7LxCt3vn/JVQSQ42
 RDWX6d1xP+4WJzrP6D/hB/NhT2RsOumkCeLao3ltk1YXFUWXaRVd7+GJbTB6yv6TxvEXf8yUlHO
 3E5tNrTK1VrEMYqgcmsdlfYUDuRATWhQtvUnsTbbpzWUeNx4N/1tX0uHZsAYqgXL2VD56JtXw5d
 Deb1muGjnsGSwqtrvXCJ5Gx+NuV3mksupxKdgFzVOn4WGROCt9vN9h9Ucdm+k++dbx7/qemoygh
 GoV70upgwlMM3T9APYRp6Q3S6mYPUnqCAi9iZOF4Bn9UKfE82JU0TMjLFmUrGsGM1bYiJ61OFTC
 nkqLgwCbuLE4bMB3Oi2tl5D7hwiJ7L5V10RetKjAzYzojMri6zUJWx0lt6LA8APf7JPuIkbmBMK
 XBqzpg8yCMpSkelNwBDicsnqUcAJ8jr19aqKR+9VP4OfglHZGQxArLGLHdjg1FlTVluwgKWJvdD
 pVbtS4zy2nWqYQxCH6gaNm1wp05GGbIhXR0adpTEoZ827Fn+aKBaCQy+xn8TIxkEIZQHkBR3nDg
 ESan10ZWNEx+NOSt5/b523XKx14bfP9ECChRhj8ZWwzahGAffymW1MflvMNyVyCMnnmxwY14eXU
 Xxj2TbgKOxTIWhQ==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: ZOa_5zYmAinjgkCVU1YuhPe0V8nc5BTlqMggopfOTxg_1798873581
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The protocol does not say that a request with a reply payload must
always get a reply. QEMU did not reply to GET_EDID with an invalid
scanout id, and the back-end, waiting for it, stalled its control
queue.

Require a reply to every such request, in request order, and report
errors in the reply payload, using the virtio-gpu response header type
where there is one.

Reviewed-by: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index ac4dc6c59c9f..2f34e61c8c72 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -204,6 +204,19 @@ requests sent before the stop may still arrive after it. The back-end
 must consume and discard replies to requests it abandoned, so they are
 not taken for the replies to later requests.
 
+Replies
+-------
+
+The front-end must reply to every request that has a reply payload,
+even when the request is invalid, since the back-end may wait for it.
+The reply has the same request type, the reply flag set, and the reply
+payload documented for the request. Replies are sent in the order of
+the requests.
+
+Errors are reported in the reply payload when it allows it. For a
+virtio-gpu response structure, the ``type`` field of its header is set
+to one of the ``VIRTIO_GPU_RESP_ERR_*`` values.
+
 Message types
 -------------
 

-- 
2.56.1.663.g77904e546de3

